From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pdftotext: 2.2.1 -> 2.2.2
Date: Fri, 26 Nov 2021 12:37:55 +0000
Message-ID: <147181.rc757467274@nixpkgs.nixlore.dev>
In-Reply-To: <147181.patch.c4901799139a@nixpkgs.nixlore.dev>
References: <147181@nixpkgs.nixlore.dev> <147181.patch.c4901799139a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147181#discussion_r757467274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdftotext/default.nix b/pkgs/development/python-modules/pdftotext/default.nix
> @@ -2,18 +2,13 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "a067c121654917ecbe07fbd71c807c34bbdb1ea029e269ddd11925ee7e191d3f";
> +    sha256 = "sha256-Kpqom8YgIkCHgbOdGI+r9aOtEQO2Yw8yxOJ+OV95Zu4=";
>    };
>  
> -  postPatch = lib.optionalString stdenv.isDarwin ''

Please drop the now unused stdenv input.
