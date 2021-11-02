From: "smaximov" <smaximov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir-ls: build LS using the same Elixir version that is used to run LS
Date: Tue, 02 Nov 2021 13:54:32 +0000
Message-ID: <144244.c957626394@nixpkgs.nixlore.dev>
In-Reply-To: <144244@nixpkgs.nixlore.dev>
References: <144244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144244#issuecomment-957626394
X-GitHub-Login: smaximov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that those functions are used by other packages as well, so the change might involve something like 5 packages.

I found a few other packages that also use `fetchMixDeps`/`mixRelease`, but none of them accept `elixir` as the input, so I decided to leave them be.
