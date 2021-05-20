From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine: fetchpatch to fix execution on wayland; some cleanup
Date: Thu, 20 May 2021 20:58:13 +0000
Message-ID: <121493.rc636465743@nixpkgs.nixlore.dev>
In-Reply-To: <121493.patch.13186d181068@nixpkgs.nixlore.dev>
References: <121493@nixpkgs.nixlore.dev> <121493.patch.13186d181068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121493#discussion_r636465743
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
> @@ -22,9 +63,24 @@ let
>  
>    patches = [
>      ./clementine-spotify-blob.patch
> +    (fetchpatch { # fix execution on wayland (1.4.0rc1-131-g2179027a6)

Please add a reference to the upstream issue as well. It's nice to have that context if someone wants to look into the background of the patch.
