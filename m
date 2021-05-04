From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.surepy: 0.5.0 -> 0.6.0
Date: Tue, 04 May 2021 22:07:32 +0000
Message-ID: <121732.rc626142075@nixpkgs.nixlore.dev>
In-Reply-To: <121732.patch.f417ed0e69dc@nixpkgs.nixlore.dev>
References: <121732@nixpkgs.nixlore.dev> <121732.patch.f417ed0e69dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121732#discussion_r626142075
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rich/default.nix b/pkgs/development/python-modules/rich/default.nix
> @@ -1,40 +1,46 @@
> [...]
> -, poetry
> +, poetry-core
>  , pygments
> -, typing-extensions
>  , pytestCheckHook
> +, pythonOlder
> +, typing-extensions
>  }:

Some people sort these packages by the order they are used in, so I wouldn't apply sorting here. Also makes diffs harder to read.
