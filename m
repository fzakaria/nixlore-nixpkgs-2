From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: add optional libva and vulkan support
Date: Sat, 13 Mar 2021 11:01:37 +0000
Message-ID: <116007.rc593736596@nixpkgs.nixlore.dev>
In-Reply-To: <116007.r611588180@nixpkgs.nixlore.dev>
References: <116007@nixpkgs.nixlore.dev> <116007.r611588180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116007#discussion_r593736596
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22862,6 +22862,8 @@ in
>  
>    google-chrome = callPackage ../applications/networking/browsers/google-chrome { gconf = gnome2.GConf; };
>  
> +  google-chrome-vulkan = google-chrome.override { vulkanSupport = true; };
> +

```suggestion
```
