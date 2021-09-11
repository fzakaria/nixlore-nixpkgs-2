From: "dsg22" <dsg22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: Fix URL to audacity_xdg_paths.patch
Date: Sat, 11 Sep 2021 12:44:10 +0000
Message-ID: <137332.rc706608882@nixpkgs.nixlore.dev>
In-Reply-To: <137332.rc706608339@nixpkgs.nixlore.dev>
References: <137332@nixpkgs.nixlore.dev> <137332.rc706608339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137332#discussion_r706608882
X-GitHub-Login: dsg22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      (fetchpatch {
> -      url = "https://github.com/audacity/audacity/pull/831/commits/007852e51fcbb5f1f359d112f28b8984a604dac6.patch";
> +      url = "https://github.com/audacity/audacity/commit/7f8135e112a0e1e8e906abab9339680d1e491441.patch";
>        sha256 = "0zp2iydd46analda9cfnbmzdkjphz5m7dynrdj5qdnmq6j3px9fw";

> Did you verify that the hash is still the same?

Yep, I've built the package with this patch and audacity ran successfully.
