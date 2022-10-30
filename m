From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rnote, poppler: update
Date: Sun, 30 Oct 2022 20:16:45 +0000
Message-ID: <194232.rc1008920550@nixpkgs.nixlore.dev>
In-Reply-To: <194232.rc1008870787@nixpkgs.nixlore.dev>
References: <194232@nixpkgs.nixlore.dev> <194232.rc1008870787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194232#discussion_r1008920550
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/rnote/default.nix b/pkgs/applications/graphics/rnote/default.nix
> @@ -54,6 +57,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      alsa-lib
> +    cmake

It still should go to `nativeBuildInputs`, though.
