From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] curl: fix noproxy tailmatch issue
Date: Sun, 26 Mar 2023 14:47:13 +0000
Message-ID: <222919.rc1148572010@nixpkgs.nixlore.dev>
In-Reply-To: <222919.patch.2c5c3f1cfff7@nixpkgs.nixlore.dev>
References: <222919@nixpkgs.nixlore.dev> <222919.patch.2c5c3f1cfff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222919#discussion_r1148572010
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -58,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    patches = [
> +    ./7.85.0-noproxy-tailmatch.patch

```suggestion
    ./7.87.0-noproxy-tailmatch.patch
```
