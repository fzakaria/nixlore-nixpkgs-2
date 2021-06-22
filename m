From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add tonelib-gfx
Date: Tue, 22 Jun 2021 15:28:53 +0000
Message-ID: <127712.rc656336062@nixpkgs.nixlore.dev>
In-Reply-To: <127712.rc656329240@nixpkgs.nixlore.dev>
References: <127712@nixpkgs.nixlore.dev> <127712.rc656329240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127712#discussion_r656336062
X-GitHub-Login: dan4ik605743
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

Yes, it is for this version
