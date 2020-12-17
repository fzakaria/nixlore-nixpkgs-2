From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_0: init at 1.0.1
Date: Thu, 17 Dec 2020 19:35:17 +0000
Message-ID: <106454.rc545351302@nixpkgs.nixlore.dev>
In-Reply-To: <106454.patch.bd84125082c1@nixpkgs.nixlore.dev>
References: <106454@nixpkgs.nixlore.dev> <106454.patch.bd84125082c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106454#discussion_r545351302
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6046,6 +6046,9 @@ in
>    nomad_0_12 = callPackage ../applications/networking/cluster/nomad/0.12.nix {
>      buildGoPackage = buildGo114Package;
>    };
> +  nomad_1_0 = callPackage ../applications/networking/cluster/nomad/1.0.nix {

How many versions of nomad do we need to keep?
