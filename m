From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.py-multicodec: init at 0.2.1
Date: Tue, 09 Feb 2021 14:04:00 +0000
Message-ID: <112518.rc572908739@nixpkgs.nixlore.dev>
In-Reply-To: <112518.patch.a4cca84b0aeb@nixpkgs.nixlore.dev>
References: <112518@nixpkgs.nixlore.dev> <112518.patch.a4cca84b0aeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112518#discussion_r572908739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-multicodec/default.nix b/pkgs/development/python-modules/py-multicodec/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-2aK+bfhqCMqSO+mtrHIfNQmQpQHpwd7yHseI/3O7Sp4=";
> +  };
> +
> +  patches = [
> +    # Error without this patch:
> +    # Failed: [pytest] section in setup.cfg files is no longer supported, change to [tool:pytest] instead.
> +    ./pytest.patch

substituteInPlace would remove the patch file and it should be simple enough.
