From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spicetify-cli: change sha256 to hash and don't use pname
Date: Wed, 07 Jun 2023 17:52:14 +0000
Message-ID: <236215.rc1221973119@nixpkgs.nixlore.dev>
In-Reply-To: <236215.patch.116e050d768f@nixpkgs.nixlore.dev>
References: <236215@nixpkgs.nixlore.dev> <236215.patch.116e050d768f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236215#discussion_r1221973119
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/spicetify-cli/default.nix b/pkgs/applications/misc/spicetify-cli/default.nix
> @@ -2,13 +2,13 @@
> [...]
> +  version = "2.20.0";
>  
>    src = fetchFromGitHub {
>      owner = "spicetify";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-ax1e4M+BReVjudcmR1fatMzH/zTNCPG4BWoSNJPQFts=";
> +    sha256 = "sha256-6pOFDQqzxA1eHI66BHL9Yst1PtGyJzhmFveCErBA2pU=";

```suggestion
    hash = "sha256-6pOFDQqzxA1eHI66BHL9Yst1PtGyJzhmFveCErBA2pU=";
```
