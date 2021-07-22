From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyls-flake8: init at 0.4.0
Date: Thu, 22 Jul 2021 14:44:17 +0000
Message-ID: <131057.rc674868816@nixpkgs.nixlore.dev>
In-Reply-To: <131057.patch.cafa8febea59@nixpkgs.nixlore.dev>
References: <131057@nixpkgs.nixlore.dev> <131057.patch.cafa8febea59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131057#discussion_r674868816
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyls-flake8/default.nix b/pkgs/development/python-modules/pyls-flake8/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "pyls-flake8";
> +  version = "0.4.0";
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "emanspeaks";
> +    repo = "pyls-flake8";
> +    rev = "3df8606ad821100e64743f457c77c20170bde722";

https://github.com/emanspeaks/pyls-flake8/issues/8
