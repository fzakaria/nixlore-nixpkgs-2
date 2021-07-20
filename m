From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.mysql-connector: Fix on darwin
Date: Tue, 20 Jul 2021 09:30:38 +0000
Message-ID: <130734.rc672962485@nixpkgs.nixlore.dev>
In-Reply-To: <130734.patch.6ce6aae6743f@nixpkgs.nixlore.dev>
References: <130734@nixpkgs.nixlore.dev> <130734.patch.6ce6aae6743f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130734#discussion_r672962485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mysql-connector/default.nix b/pkgs/development/python-modules/mysql-connector/default.nix
> @@ -31,6 +42,9 @@ in buildPythonPackage rec {
>      homepage = "https://github.com/mysql/mysql-connector-python";
>      changelog = "https://raw.githubusercontent.com/mysql/mysql-connector-python/${version}/CHANGES.txt";
>      license = [ lib.licenses.gpl2Only ];
> -    maintainers = with lib.maintainers; [ ];
> +    maintainers = with lib.maintainers; [
> +      neosimsim
> +      turion
> +    ];

```suggestion
    maintainers = with lib.maintainers; [ neosimsim turion ];
```
