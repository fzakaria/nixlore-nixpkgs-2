From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtiff: 4.3.0 -> 4.4.0
Date: Thu, 02 Jun 2022 21:56:04 +0000
Message-ID: <175986.rc888443716@nixpkgs.nixlore.dev>
In-Reply-To: <175986.patch.6ffe4109839c@nixpkgs.nixlore.dev>
References: <175986@nixpkgs.nixlore.dev> <175986.patch.6ffe4109839c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175986#discussion_r888443716
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -16,7 +16,7 @@ stdenv.mkDerivation {
>  
>    # Ensure that the bundled libraries are not used at all
>    prePatch = "rm -rf Source/Lib* Source/OpenEXR Source/ZLib";
> -  patches = [ ./unbundle.diff ];
> +  patches = [ ./unbundle.diff ./libtiff-4.4.0.diff ];

```suggestion
  patches = [
    ./unbundle.diff
    ./libtiff-4.4.0.diff
  ];
```
