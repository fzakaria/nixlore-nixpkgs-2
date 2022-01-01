From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mizani: add missing dependency
Date: Sat, 01 Jan 2022 21:40:06 +0000
Message-ID: <153096.rc777140913@nixpkgs.nixlore.dev>
In-Reply-To: <153096.patch.cb778e1f519a@nixpkgs.nixlore.dev>
References: <153096@nixpkgs.nixlore.dev> <153096.patch.cb778e1f519a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153096#discussion_r777140913
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mizani/default.nix b/pkgs/development/python-modules/mizani/default.nix
> @@ -1,15 +1,20 @@
> [...]
>  , fetchFromGitHub
> -, lib
>  , matplotlib
>  , palettable
>  , pandas
>  , pytestCheckHook
> +, pythonOlder
> +, scipy

nit: alphabetize
