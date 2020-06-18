From: "tteggel" <tteggel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: fix build
Date: Thu, 18 Jun 2020 11:40:40 +0000
Message-ID: <90626.rc442163264@nixpkgs.nixlore.dev>
In-Reply-To: <90626.rc441905023@nixpkgs.nixlore.dev>
References: <90626@nixpkgs.nixlore.dev> <90626.rc441905023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90626#discussion_r442163264
X-GitHub-Login: tteggel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/open-vm-tools/default.nix b/pkgs/applications/virtualization/open-vm-tools/default.nix
> @@ -13,6 +13,7 @@ stdenv.mkDerivation rec {
>      repo   = "open-vm-tools";
>      rev    = "stable-${version}";
>      sha256 = "0idh8dqwb1df2di689090k9x1iap35jk3wg8yb1g70byichmscqb";
> +    name   = "${pname}-${version}-source";

My bad I put this in because I screwed up a fetch and needed to force my local env to redo it. Removed.
