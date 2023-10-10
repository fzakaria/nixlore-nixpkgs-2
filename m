From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gerrit: 3.8.0 -> 3.8.2
Date: Tue, 10 Oct 2023 04:28:54 +0000
Message-ID: <260129.rc1351401417@nixpkgs.nixlore.dev>
In-Reply-To: <260129.patch.4687df882464@nixpkgs.nixlore.dev>
References: <260129@nixpkgs.nixlore.dev> <260129.patch.4687df882464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260129#discussion_r1351401417
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gerrit/default.nix b/pkgs/applications/version-management/gerrit/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "gerrit";
> -  version = "3.8.0";
> +  version = "3.8.2";
>  
>    src = fetchurl {
>      url = "https://gerrit-releases.storage.googleapis.com/gerrit-${version}.war";
> -    sha256 = "sha256-wial+K5eUZSJ+asFBLrFoJQOLWLHkl5ot4b4CIsg7Tc=";
> +    sha256 = "sha256-irzzG8qLJaBdRULGRyoYkn0tc4Yfcg/xe2SLriD8mtM=";

non-blocking
```suggestion
    hash = "sha256-irzzG8qLJaBdRULGRyoYkn0tc4Yfcg/xe2SLriD8mtM=";
```
