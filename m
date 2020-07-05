From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eid-mw: 4.4.16 -> 4.4.27
Date: Sun, 05 Jul 2020 19:00:18 +0000
Message-ID: <92252.rc449908146@nixpkgs.nixlore.dev>
In-Reply-To: <92252.patch.40e7f275639e@nixpkgs.nixlore.dev>
References: <92252@nixpkgs.nixlore.dev> <92252.patch.40e7f275639e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92252#discussion_r449908146
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/eid-mw/default.nix b/pkgs/tools/security/eid-mw/default.nix
> @@ -8,29 +8,24 @@
> [...]
> -  src = fetchFromGitHub {
> -    sha256 = "1q82fw63xzrnrgh1wyh457hal6vfdl6swqfq7l6kviywiwlzx7kd"; 
> -    rev = "v${version}";
> -    repo = "eid-mw";
> -    owner = "Fedict";
> +  src = fetchurl {
> +    url = "https://dist.eid.belgium.be/continuous/sources/eid-mw-${version}-v${version}.tar.gz";
> +    sha256 = "02dbwgnkzpxkc4avs7zcrrwbjn2v59g5ffpb6vcfi80ybimw9hm6";

Why is this moving away from GitHub, since it seems to have this version?

https://github.com/Fedict/eid-mw/releases/tag/v4.4.27

Also, it already seems to have a newer release?

https://github.com/Fedict/eid-mw/releases/tag/v5.0.5
