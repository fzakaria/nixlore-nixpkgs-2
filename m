From: "geluk" <geluk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.ansible-pylibssh: init at 1.1.0
Date: Thu, 24 Aug 2023 19:41:28 +0000
Message-ID: <247367.rc1304784564@nixpkgs.nixlore.dev>
In-Reply-To: <247367.rc1303284298@nixpkgs.nixlore.dev>
References: <247367@nixpkgs.nixlore.dev> <247367.rc1303284298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247367#discussion_r1304784564
X-GitHub-Login: geluk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/expandvars/default.nix b/pkgs/development/python-modules/expandvars/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "expandvars";
> +  version = "0.9.0";
> +  format = "pyproject";
> +
> +  disabled = pythonOlder "3.4";

Looks like v1.0.0 existed for a moment, and was then pulled again. The release is now named v0.11.0. I have updated the PR to address this, and bumped the requirement to Python >= 3.6.
