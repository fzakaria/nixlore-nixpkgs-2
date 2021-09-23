From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy: 3.0.6 -> 3.1.3, python3Packages.thinc: 8.0.3 -> 8.0.10
Date: Thu, 23 Sep 2021 21:06:59 +0000
Message-ID: <139142.rc715155167@nixpkgs.nixlore.dev>
In-Reply-To: <139142.patch.fb78eaf295ed@nixpkgs.nixlore.dev>
References: <139142@nixpkgs.nixlore.dev> <139142.patch.fb78eaf295ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139142#discussion_r715155167
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thinc/default.nix b/pkgs/development/python-modules/thinc/default.nix
> @@ -13,25 +13,29 @@
> [...]
> +  version = "8.0.10";
> +
> +  disabled = pythonOlder "3.6";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    hash = "sha256-w3CnpG0BtYjY1fmdjV42s8usRRJjg1b6Qw9/Urs6iJc=";
> +    sha256 = "07q04k552f8zl989yl9409b2p6mpf93qa5sa3rgqmgp64j6xpr5m";

Same note re sha256.
