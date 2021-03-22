From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/testing-python: disable line length check
Date: Mon, 22 Mar 2021 13:38:55 +0000
Message-ID: <117219.c804068334@nixpkgs.nixlore.dev>
In-Reply-To: <117219@nixpkgs.nixlore.dev>
References: <117219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117219#issuecomment-804068334
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When does the linter fail? It should fail at script generation time, not at test execution time.
