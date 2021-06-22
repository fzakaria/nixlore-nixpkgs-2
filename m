From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add tonelib-gfx
Date: Tue, 22 Jun 2021 15:21:45 +0000
Message-ID: <127712.rc656329240@nixpkgs.nixlore.dev>
In-Reply-To: <127712.patch.082131efbf8e@nixpkgs.nixlore.dev>
References: <127712@nixpkgs.nixlore.dev> <127712.patch.082131efbf8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127712#discussion_r656329240
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tonelib-gfx/default.nix b/pkgs/applications/audio/tonelib-gfx/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "tonelib-gfx";
> +  version = "4.6.6";
> +
> +  src = fetchurl {
> +    url = "https://www.tonelib.net/download/0509/ToneLib-GFX-amd64.deb";

Does the 0509 mean this download is versioned or is the file later replaced when a new version comes out?
