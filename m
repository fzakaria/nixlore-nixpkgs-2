From: "dan4ik605743" <dan4ik605743@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] add tonelib-gfx
Date: Tue, 22 Jun 2021 02:33:23 +0000
Message-ID: <127712.rc655831859@nixpkgs.nixlore.dev>
In-Reply-To: <127712.rc655788483@nixpkgs.nixlore.dev>
References: <127712@nixpkgs.nixlore.dev> <127712.rc655788483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127712#discussion_r655831859
X-GitHub-Login: dan4ik605743
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/tonelib-gfx/default.nix b/pkgs/applications/audio/tonelib-gfx/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +stdenv.mkDerivation
> +{
> +  name = "tonelib-gfx";
> +  src = fetchurl
> +    {
> +      url = "https://www.tonelib.net/download/ToneLib-GFX-amd64.deb";
> +      sha256 = "sha256-wdX3SQSr0IZHsTUl+1Y0iETme3gTyryexhZ/9XHkGeo=";
> +    };

I'll figure it out well now, add a maintainer. But I'm not on the maintainer list yet. Will I be added to the list before adding the package?
> maintainers = with maintainers; [dan4ik605743];
To avoid the error dan4ik605743 not found
