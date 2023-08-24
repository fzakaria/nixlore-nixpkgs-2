From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: enable experimental features
Date: Thu, 24 Aug 2023 09:17:29 +0000
Message-ID: <251115.rc1304046420@nixpkgs.nixlore.dev>
In-Reply-To: <251115.r1593151643@nixpkgs.nixlore.dev>
References: <251115@nixpkgs.nixlore.dev> <251115.r1593151643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251115#discussion_r1304046420
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32713,6 +32713,10 @@ with pkgs;
>  
>    waybar = callPackage ../applications/misc/waybar { };
>  
> +  waybar-experimental = callPackage ../applications/misc/waybar {
> +    experimentalPatches = true;
> +  };
> +

```suggestion
  waybar-experimental = waybar.override {
    experimentalPatches = true;
  };

```
