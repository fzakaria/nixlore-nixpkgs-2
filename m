From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sip_5: init at 5.5.0
Date: Fri, 01 Jan 2021 11:32:07 +0000
Message-ID: <108041.rc550759545@nixpkgs.nixlore.dev>
In-Reply-To: <108041.rc550493352@nixpkgs.nixlore.dev>
References: <108041@nixpkgs.nixlore.dev> <108041.rc550493352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108041#discussion_r550759545
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyqt/5.x.nix b/pkgs/development/python-modules/pyqt/5.x.nix
> @@ -103,39 +106,20 @@ in buildPythonPackage rec {
> [...]
> +  ++ lib.optional withWebSockets "PyQt5.QtWebSockets"
> +  ++ lib.optional withWebKit "PyQt5.QtWebKit"
> +  ++ lib.optional withMultimedia "PyQt5.QtMultimedia"
> +  ++ lib.optional withConnectivity "PyQt5.QtConnectivity"
> +  ;
> 
> -  doCheck = true;
> +  doCheck = false;

I think there are not actual tests, but I set it back to true.
