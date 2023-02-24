From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package python3Packages.pre-commit-hook-ensure-sops
Date: Fri, 24 Feb 2023 07:34:27 +0000
Message-ID: <209451.c1442950410@nixpkgs.nixlore.dev>
In-Reply-To: <209451@nixpkgs.nixlore.dev>
References: <209451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209451#issuecomment-1442950410
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't exactly look like a library. And even if it is - now that we have an executable, it may be wise to also add it to `all-packages.nix` with `toPythonApplication`.

Use as a library would probably be next to none. I can refactor into a `all-packages.nix` application. 

Just to clarify, the package files would exist in e.g. `tools/misc` and the it would be declared and with `default.nix` similar to e.g. `pre-commit`?

~~~
pre-commit = callPackage ../tools/misc/pre-commit { };
~~~
