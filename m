From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Openimageio, Blender: fix failing builds
Date: Sun, 21 Mar 2021 16:41:41 +0000
Message-ID: <117128.rc598305869@nixpkgs.nixlore.dev>
In-Reply-To: <117128.patch.db380da1d9c2@nixpkgs.nixlore.dev>
References: <117128@nixpkgs.nixlore.dev> <117128.patch.db380da1d9c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117128#discussion_r598305869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/openimageio/2.x.nix b/pkgs/applications/graphics/openimageio/2.x.nix
> @@ -11,26 +11,20 @@
> [...]
>      repo = "oiio";
>      rev = "Release-${version}";
> -    sha256 = "1bbxx3bcc5jlb90ffxbk29gb8227097rdr8vg97vj9axw2mjd5si";
> +    sha256 = "16z8lnsqhljbfaarfwx9rc95p0a9wxf4p271j6kxdfknjb88p56i";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove fetchpatch from inputs.
