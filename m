From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.trove-classifiers: init at 2022.12.22
Date: Sun, 01 Jan 2023 17:54:26 +0000
Message-ID: <208628.rc1059780135@nixpkgs.nixlore.dev>
In-Reply-To: <208628.patch.99b2ddfa1be8@nixpkgs.nixlore.dev>
References: <208628@nixpkgs.nixlore.dev> <208628.patch.99b2ddfa1be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208628#discussion_r1059780135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trove-classifiers/default.nix b/pkgs/development/python-modules/trove-classifiers/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-/g/j8IWYcWGu4qWoU8fMfN9kUVxZZdV62Wj92Mw7A2I=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    calver
> +    pytest

we never propagated pytest to allow overwriting, please add it to buildInputs.
