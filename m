From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kinparse: init at unstable-2019-12-18
Date: Tue, 11 Aug 2020 03:45:13 +0000
Message-ID: <95120.rc468309171@nixpkgs.nixlore.dev>
In-Reply-To: <95120.patch.661b169fe5ec@nixpkgs.nixlore.dev>
References: <95120@nixpkgs.nixlore.dev> <95120.patch.661b169fe5ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95120#discussion_r468309171
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kinparse/default.nix b/pkgs/development/python-modules/kinparse/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  doCheck = true;
> +  pythonImportsCheck = [ "kinparse" ];
> +
> +  checkInputs = with python3Packages; [
> +    pytest
> +  ];
> +
> +  propagatedBuildInputs = with python3Packages; [

```suggestion
  propagatedBuildInputs = [
```
