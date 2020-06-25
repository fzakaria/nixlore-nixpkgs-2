From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] processing: 3.5.3 -> 3.5.4
Date: Thu, 25 Jun 2020 14:08:21 +0000
Message-ID: <91398.rc445586336@nixpkgs.nixlore.dev>
In-Reply-To: <91398.rc445584317@nixpkgs.nixlore.dev>
References: <91398@nixpkgs.nixlore.dev> <91398.rc445584317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91398#discussion_r445586336
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/processing/default.nix b/pkgs/applications/graphics/processing/default.nix
> @@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
>      ${xmlstarlet}/bin/xmlstarlet ed --inplace -P -d '//get[@src="http://download.processing.org/reference.zip"]' build/build.xml
>      install -D -m0444 ${fetchurl {
>                            url    = "http://download.processing.org/reference.zip";
> -                          sha256 = "198bpk8mzns6w5h0zdf50wr6iv7sgdi6v7jznj5rbsnpgyilxz35";
> +                          sha256 = "19gj6gvszssg3czac5fcn9yg06739k0i9idc4k37k7wp5yqzs510";

If you change it, you could also add a comment with along the following lines:

```
# Use archive.org link for reproducibility until the following issue is fixed:
# https://github.com/processing/processing/issues/5711
```
