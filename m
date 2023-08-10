From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change `types.string` error to a warning instead
Date: Thu, 10 Aug 2023 09:22:48 +0000
Message-ID: <248278.c1672867960@nixpkgs.nixlore.dev>
In-Reply-To: <248278@nixpkgs.nixlore.dev>
References: <248278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248278#issuecomment-1672867960
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can get a trace for a warning using `NIX_ABORT_ON_WARN=1`, `--impure`, see https://nixos.org/manual/nixpkgs/stable/#sec-function-library-lib.trivial.warn
I presume we have an informative added error context when we access the type? Or it might just print the location of the `types.string`?

We should explain how to solve the problem instead of referring to a discussion following a post claiming *that* we should get rid of it (instead of why and how!).
