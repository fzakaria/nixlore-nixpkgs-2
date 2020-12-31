From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sip_5: init at 5.5.0
Date: Thu, 31 Dec 2020 14:24:16 +0000
Message-ID: <108041.rc550493352@nixpkgs.nixlore.dev>
In-Reply-To: <108041.patch.6347fdf07101@nixpkgs.nixlore.dev>
References: <108041@nixpkgs.nixlore.dev> <108041.patch.6347fdf07101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108041#discussion_r550493352
X-GitHub-Login: SuperSandro2000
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

Can you add a comment why tests are disabled?
