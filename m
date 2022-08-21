From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.cairo-lang: init at 0.9.1
Date: Sun, 21 Aug 2022 02:51:33 +0000
Message-ID: <187319.rc950777274@nixpkgs.nixlore.dev>
In-Reply-To: <187319.patch.3d2ae0fbb476@nixpkgs.nixlore.dev>
References: <187319@nixpkgs.nixlore.dev> <187319.patch.3d2ae0fbb476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187319#discussion_r950777274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipfshttpclient/default.nix b/pkgs/development/python-modules/ipfshttpclient/default.nix
> @@ -80,6 +80,8 @@ buildPythonPackage rec {
>      runHook postCheck
>    '';
>  
> +  doCheck = false;

Whats this?
