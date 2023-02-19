From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cardinal: 22.11 -> 22.12
Date: Sun, 19 Feb 2023 17:02:13 +0000
Message-ID: <216673.rc1111279043@nixpkgs.nixlore.dev>
In-Reply-To: <216673.rc1111247670@nixpkgs.nixlore.dev>
References: <216673@nixpkgs.nixlore.dev> <216673.rc1111247670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216673#discussion_r1111279043
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cardinal/default.nix b/pkgs/applications/audio/cardinal/default.nix
> @@ -48,6 +59,7 @@ stdenv.mkDerivation rec {
>      libarchive
>      liblo
>      libsamplerate
> +    libsndfile
>      mesa
>      python3

mesa is a library, so that sounds suspicious. Maybe try building without mesa altogether...
