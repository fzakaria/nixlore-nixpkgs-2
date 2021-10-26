From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_4: 4.4 -> 4.4.1
Date: Tue, 26 Oct 2021 09:40:02 +0000
Message-ID: <142929.rc736345544@nixpkgs.nixlore.dev>
In-Reply-To: <142929.patch.205b617053ad@nixpkgs.nixlore.dev>
References: <142929@nixpkgs.nixlore.dev> <142929.patch.205b617053ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142929#discussion_r736345544
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/4.nix b/pkgs/development/libraries/ffmpeg/4.nix
> @@ -7,43 +7,8 @@
>  }@args:
>  
>  callPackage ./generic.nix (rec {
> -  version = "4.4";
> -  branch = "4.4";
> -  sha256 = "03kxc29y8190k4y8s8qdpsghlbpmchv1m8iqygq2qn0vfm4ka2a2";
> +  version = "4.4.1";
> +  branch = "4.4.1";

```suggestion
  branch = version;
```
