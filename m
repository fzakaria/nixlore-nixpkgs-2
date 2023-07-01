From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rclone: 1.62.2 -> 1.63.0
Date: Sat, 01 Jul 2023 20:57:51 +0000
Message-ID: <240743.rc1248974472@nixpkgs.nixlore.dev>
In-Reply-To: <240743.patch.602948ec936d@nixpkgs.nixlore.dev>
References: <240743@nixpkgs.nixlore.dev> <240743.patch.602948ec936d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240743#discussion_r1248974472
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rclone/default.nix b/pkgs/applications/networking/sync/rclone/default.nix
> @@ -5,16 +5,16 @@
> [...]
> +  version = "1.63.0";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-nG3XW6OGzfbvkBmlmeOCnVRFun3EWIVLLvMXGhOAi+4=";
> +    sha256 = "sha256-ojP1Uf9iP6kOlzW8qsUx1SnMRxFZLsgkjFD4LVH0oTI=";

```suggestion
    hash = "sha256-ojP1Uf9iP6kOlzW8qsUx1SnMRxFZLsgkjFD4LVH0oTI=";
```
