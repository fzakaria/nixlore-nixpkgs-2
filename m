From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] backblaze: 2.0.2 -> 2.1.0
Date: Mon, 30 Nov 2020 01:11:16 +0000
Message-ID: <105390.rc532300505@nixpkgs.nixlore.dev>
In-Reply-To: <105390.patch.daf4944dd5cb@nixpkgs.nixlore.dev>
References: <105390@nixpkgs.nixlore.dev> <105390.patch.daf4944dd5cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105390#discussion_r532300505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/backblaze-b2/default.nix b/pkgs/development/tools/backblaze-b2/default.nix
> @@ -1,34 +1,28 @@
> [...]
> -    sha256 = "00zs0a580vvfm2w4ja68mc46360p475wlgagjkq1hi4m8s4qwd75";
> +    sha256 = "uL51F5/+dSMhjnJJtX/aEJh0WvKvQIryJPwW+HDfd84=";
>    };
>  
>    propagatedBuildInputs = with python3Packages; [
> +    arrow
>      b2sdk
>      class-registry

```suggestion
    phx-class-registry
```
