From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vokoscreenNG: 3.0.5 -> 3.0.8
Date: Wed, 03 Feb 2021 16:45:15 +0000
Message-ID: <111762.rc569570311@nixpkgs.nixlore.dev>
In-Reply-To: <111762.patch.f01474f4e1cd@nixpkgs.nixlore.dev>
References: <111762@nixpkgs.nixlore.dev> <111762.patch.f01474f4e1cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111762#discussion_r569570311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vokoscreen-ng/default.nix b/pkgs/applications/video/vokoscreen-ng/default.nix
> @@ -19,21 +20,19 @@
> [...]
>      rev = version;
> -    sha256 = "1spyqw8h8bkc1prdb9aixiw5h3hk3gp2p0nj934bnwq04kmfp660";
> +    sha256 = "1302663hyp2xxhaavhfky24a2p9gz23i3rykmrc6c1n23h24snri";
>    };
>  
>    patches = [
> -    # Better linux integration
> -    (fetchpatch {

Please remove fetchpatch from inputs.
