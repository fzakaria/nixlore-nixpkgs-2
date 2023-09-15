From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.automx2: init at 2022.01
Date: Fri, 15 Sep 2023 23:42:27 +0000
Message-ID: <255353.rc1327866713@nixpkgs.nixlore.dev>
In-Reply-To: <255353.patch.55b15e19908d@nixpkgs.nixlore.dev>
References: <255353@nixpkgs.nixlore.dev> <255353.patch.55b15e19908d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255353#discussion_r1327866713
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/automx2/default.nix b/pkgs/development/python-modules/automx2/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +, fetchPypi
> +, flask
> +, flask-migrate
> +, ldap3
> +}:
> +buildPythonPackage rec {
> +  pname = "automx2";
> +  version = "2022.1";

```suggestion
  version = "2022.1";
  format = "setuptools";
```
