From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openafs: Patch for Linux kernel 5.18
Date: Mon, 04 Jul 2022 00:12:20 +0000
Message-ID: <179402.rc912555423@nixpkgs.nixlore.dev>
In-Reply-To: <179402.patch.fdc792bf6178@nixpkgs.nixlore.dev>
References: <179402@nixpkgs.nixlore.dev> <179402.patch.fdc792bf6178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179402#discussion_r912555423
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openafs/1.8/module.nix b/pkgs/servers/openafs/1.8/module.nix
> @@ -38,21 +38,21 @@ stdenv.mkDerivation {
> [...]
> -      url = "https://gerrit.openafs.org/changes/14942/revisions/006616bd8e88b2d386a5ddc23973cf3e625cb80d/patch";
> -      hash = "sha256-55sc2sKy5XkQHAv6ysVxi69+0xVsHnN2TS144UTeLHU=";
> -    })
>      # Import of code from autoconf-archive
> -    (fetchBase64Patch {
> -      url = "https://gerrit.openafs.org/changes/14943/revisions/d3782b1d4e6fd81c5432e95112eb44305f07f272/patch";
> +    (fetchpatch {
> +      url = "https://git.openafs.org/?p=openafs.git;a=patch;h=d8205bbb482554812fbe66afa3c337d991a247b6";

You are sure this hash still matches?
