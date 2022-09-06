From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rsyscall: init at 0.0.3
Date: Tue, 06 Sep 2022 15:19:27 +0000
Message-ID: <145809.rc963841794@nixpkgs.nixlore.dev>
In-Reply-To: <145809.patch.2ee617d07045@nixpkgs.nixlore.dev>
References: <145809@nixpkgs.nixlore.dev> <145809.patch.2ee617d07045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145809#discussion_r963841794
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nixdeps/default.nix b/pkgs/development/python-modules/nixdeps/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, setuptools
> +, isPy27
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "nixdeps";
> +  version = "1.0.0";
> +  disabled = isPy27;

Ideally this would use pythonOlder
