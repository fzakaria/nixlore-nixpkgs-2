From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.grad-cam: init at 1.4.6
Date: Wed, 08 Feb 2023 03:27:10 +0000
Message-ID: <215197.rc1099614322@nixpkgs.nixlore.dev>
In-Reply-To: <215197.rc1099452123@nixpkgs.nixlore.dev>
References: <215197@nixpkgs.nixlore.dev> <215197.rc1099452123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215197#discussion_r1099614322
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grad-cam/default.nix b/pkgs/development/python-modules/grad-cam/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +, tqdm
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "grad-cam";
> +  version = "1.4.6";
> +  disabled = pythonOlder "3.6";
> +  format = "setuptools";

Sure, done.
