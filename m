From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.paddleocr: init at 2.7.0.1
Date: Fri, 25 Aug 2023 04:45:42 +0000
Message-ID: <251211.rc1305131840@nixpkgs.nixlore.dev>
In-Reply-To: <251211.rc1304896564@nixpkgs.nixlore.dev>
References: <251211@nixpkgs.nixlore.dev> <251211.rc1304896564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251211#discussion_r1305131840
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/paddleocr/default.nix b/pkgs/development/python-modules/paddleocr/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +let
> +  version = "2.7.0.1";
> +in
> +buildPythonPackage {
> +  pname = "paddleocr";
> +  inherit version;
> +  format = "setuptools";
> +

Thank you for coming by !
As a matter of personal preference i dont like rec. My reason is that its not immediately clear which attributes are reused and which are not. Writing it like this make it obvious that only version is reused.
Many senior commiters will disagree with this, so please dont take this personally. But if possible, i would like to keep it like this.
