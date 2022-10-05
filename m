From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: 6.6 -> 7.0
Date: Wed, 05 Oct 2022 16:42:16 +0000
Message-ID: <184247.rc988133113@nixpkgs.nixlore.dev>
In-Reply-To: <184247.patch.744e7b269e71@nixpkgs.nixlore.dev>
References: <184247@nixpkgs.nixlore.dev> <184247.patch.744e7b269e71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184247#discussion_r988133113
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sweethome3d/default.nix b/pkgs/applications/misc/sweethome3d/default.nix
> @@ -111,13 +111,13 @@ in {
>  
>    application = mkSweetHome3D rec {
>      pname = lib.toLower module + "-application";
> -    version = "6.6";
> +    version = "7.0";

```suggestion
    version = "7.0.2";
```
