From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ols: init at nightly-2023-05-18
Date: Wed, 28 Jun 2023 14:06:08 +0000
Message-ID: <240134.rc1245270596@nixpkgs.nixlore.dev>
In-Reply-To: <240134.patch.a83d76a28743@nixpkgs.nixlore.dev>
References: <240134@nixpkgs.nixlore.dev> <240134.patch.a83d76a28743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240134#discussion_r1245270596
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ols/default.nix b/pkgs/development/tools/ols/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "ols";
> +  version = "20230421";
> +
> +  src = fetchFromGitHub {
> +    owner = "DanielGavin";
> +    repo = "ols";
> +    rev = "fd136199897d5e5c87f6f1fbfd076ed18e41d7b7";
> +    sha256 = "sha256-lRoDSc2bZSuXTam3Q5OOlSD6YAobCFKNRbtQ41Qx5EY=";

```suggestion
    hash = "sha256-lRoDSc2bZSuXTam3Q5OOlSD6YAobCFKNRbtQ41Qx5EY=";
```
