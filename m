From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freetube: 0.13.2 -> 0.14.0, add myself as maintainer
Date: Sat, 11 Sep 2021 16:01:33 +0000
Message-ID: <137207.rc706629649@nixpkgs.nixlore.dev>
In-Reply-To: <137207.patch.9d63bf4f6f6a@nixpkgs.nixlore.dev>
References: <137207@nixpkgs.nixlore.dev> <137207.patch.9d63bf4f6f6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137207#discussion_r706629649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/freetube/default.nix b/pkgs/applications/video/freetube/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "freetube";
> -  version = "0.13.2";
> +  version = "0.14.0";
>  
>    src = fetchurl {
>      url = "https://github.com/FreeTubeApp/FreeTube/releases/download/v${version}-beta/freetube_${version}_amd64.AppImage";
> -    sha256 = "sha256:0rzx66nshzcrvvd9ky0wamvv5wb0xxlf3zi25xrxmh6haimqbrpv";
> +    sha256 = "sha256:0qaghj70ffc90wck1i4217ky5d6cryrmgna2ipsc4v8dcvbyc1lh";

``sha256:`` should be removed.
