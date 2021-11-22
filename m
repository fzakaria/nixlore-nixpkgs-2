From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [DRAFT] popcorntime: init at 0.4.6
Date: Mon, 22 Nov 2021 14:09:02 +0000
Message-ID: <146773.rc754312289@nixpkgs.nixlore.dev>
In-Reply-To: <146773.patch.aa88832aa40e@nixpkgs.nixlore.dev>
References: <146773@nixpkgs.nixlore.dev> <146773.patch.aa88832aa40e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146773#discussion_r754312289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27638,6 +27638,8 @@ with pkgs;
>  
>    ponymix = callPackage ../applications/audio/ponymix { };
>  
> +  popcorntime-bin = callPackage ../applications/video/popcorntime {};

```suggestion
  popcorntime = callPackage ../applications/video/popcorntime {};
```
also you are missing the package file.
