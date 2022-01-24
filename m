From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pylibdmtx: init at 0.1.9
Date: Mon, 24 Jan 2022 20:15:22 +0000
Message-ID: <153094.rc791117102@nixpkgs.nixlore.dev>
In-Reply-To: <153094.patch.1c063489b150@nixpkgs.nixlore.dev>
References: <153094@nixpkgs.nixlore.dev> <153094.patch.1c063489b150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153094#discussion_r791117102
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibdmtx/default.nix b/pkgs/development/python-modules/pylibdmtx/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +, pillow
> +, numpy
> +, libdmtx
> +, pkg-config
> +, lib
> +}:
> +
> +buildPythonPackage rec {

Could you add `pythonImportsCheck`?
