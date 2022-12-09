From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3.pkgs.devtools: 0.8.0 -> 0.10.0
Date: Fri, 09 Dec 2022 22:59:14 +0000
Message-ID: <205361.rc1044900190@nixpkgs.nixlore.dev>
In-Reply-To: <205361.patch.fc887d9b0290@nixpkgs.nixlore.dev>
References: <205361@nixpkgs.nixlore.dev> <205361.patch.fc887d9b0290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205361#discussion_r1044900190
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devtools/default.nix b/pkgs/development/python-modules/devtools/default.nix
> @@ -11,18 +12,22 @@
> [...]
>    disabled = pythonOlder "3.6";
>  
>    src = fetchFromGitHub {
>      owner = "samuelcolvin";
>      repo = "python-${pname}";
>      rev = "v${version}";
> -    sha256 = "0yavcbxzxi1nfa1k326gsl03y8sadi5z5acamwd8b1bsiv15p757";
> +    sha256 = "sha256-x9dL/FE94OixMAmjnmfzZUcYJBqE5P2AAIFsNJF0Fxo=";

```suggestion
    hash = "sha256-x9dL/FE94OixMAmjnmfzZUcYJBqE5P2AAIFsNJF0Fxo=";
```
