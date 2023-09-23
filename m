From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tor-browser: 12.5.6 -> 13.0
Date: Sat, 23 Sep 2023 21:38:37 +0000
Message-ID: <256934.rc1335070300@nixpkgs.nixlore.dev>
In-Reply-To: <256934.rc1335070120@nixpkgs.nixlore.dev>
References: <256934@nixpkgs.nixlore.dev> <256934.rc1335070120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256934#discussion_r1335070300
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/mullvad-browser/default.nix b/pkgs/applications/networking/browsers/mullvad-browser/default.nix
> @@ -228,7 +228,7 @@ stdenv.mkDerivation rec {
>      updateScript = callPackage ../tor-browser-bundle-bin/update.nix {
>        inherit pname version meta;
>        baseUrl = "https://cdn.mullvad.net/browser/";
> -      prefix = "mullvad-browser-";
> +      name = "mullvad-browser";

Well, I changed the argument in the update script, so this change is needed for it not to break.
