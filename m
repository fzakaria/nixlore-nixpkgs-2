From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.ansible-pylibssh: init at 1.1.0
Date: Wed, 23 Aug 2023 16:40:07 +0000
Message-ID: <247367.rc1303284298@nixpkgs.nixlore.dev>
In-Reply-To: <247367.patch.eee877117500@nixpkgs.nixlore.dev>
References: <247367@nixpkgs.nixlore.dev> <247367.patch.eee877117500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247367#discussion_r1303284298
X-GitHub-Login: tjni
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

Not a problem now but for future reference, v1.0.0 only supports Python >= 3.6 (https://github.com/sayanarijit/expandvars/commit/fe711567b82e3061ded33c94510eec31b20d9aac).
