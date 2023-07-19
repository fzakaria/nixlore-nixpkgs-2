From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 20.10.23 -> 20.10.25
Date: Wed, 19 Jul 2023 17:05:11 +0000
Message-ID: <244312.rc1268374386@nixpkgs.nixlore.dev>
In-Reply-To: <244312.rc1268346336@nixpkgs.nixlore.dev>
References: <244312@nixpkgs.nixlore.dev> <244312.rc1268346336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244312#discussion_r1268374386
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -272,15 +272,15 @@ rec {
> [...]
>      mobyRev = "v${version}";
> -    mobyHash = "sha256-nBPw/M4VC9XeZ9S33HWdWSjY2J2mYpI/TPOzvLjSmJM=";
> +    mobyHash = "sha256-7s9RfLsw88aCsHr1ldjTU2Dx66Edv51Flh4uIsmsBYY=";
>      runcRev = "v1.1.4";
>      runcHash = "sha256-ougJHW1Z+qZ324P8WpZqawY1QofKnn8WezP7orzRTdA=";
> -    containerdRev = "v1.6.15";
> -    containerdHash = "sha256-Vlftq//mLYZPoT2R/lHJA6wLnqiuC+Cpy4lGQC8jCPA=";
> +    containerdRev = "v1.6.16";

I see 1.6.16 on the 20.10.14 tag https://github.com/moby/moby/blob/v20.10.24/hack/dockerfile/install/containerd.installer

Did I miss something?
