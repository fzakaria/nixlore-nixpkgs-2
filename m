From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ungoogled-chromium: 89.0.4389.114 -> 90.0.4430.85
Date: Sat, 24 Apr 2021 10:28:55 +0000
Message-ID: <120510.rc619641176@nixpkgs.nixlore.dev>
In-Reply-To: <120510.patch.eb335f697eb7@nixpkgs.nixlore.dev>
References: <120510@nixpkgs.nixlore.dev> <120510.patch.eb335f697eb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120510#discussion_r619641176
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -161,15 +161,7 @@ let
>      patches = [
>        ./patches/no-build-timestamps.patch # Optional patch to use SOURCE_DATE_EPOCH in compute_build_timestamp.py (should be upstreamed)
>        ./patches/widevine-79.patch # For bundling Widevine (DRM), might be replaceable via bundle_widevine_cdm=true in gnFlags
> -      # ++ optional (versionRange "68" "72") (githubPatch "<patch>" "0000000000000000000000000000000000000000000000000000000000000000")

Worth keeping this comment to describe how to use githubPatch?
