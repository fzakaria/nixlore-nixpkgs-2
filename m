From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_0: init at 1.0.1
Date: Thu, 17 Dec 2020 20:57:16 +0000
Message-ID: <106454.rc545398708@nixpkgs.nixlore.dev>
In-Reply-To: <106454.rc545351302@nixpkgs.nixlore.dev>
References: <106454@nixpkgs.nixlore.dev> <106454.rc545351302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106454#discussion_r545398708
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6046,6 +6046,9 @@ in
>    nomad_0_12 = callPackage ../applications/networking/cluster/nomad/0.12.nix {
>      buildGoPackage = buildGo114Package;
>    };
> +  nomad_1_0 = callPackage ../applications/networking/cluster/nomad/1.0.nix {

@Mic92 ~roughly speaking N-1, N, N+1, where N is the last stable release (typically around the third patch release for a version is where I'd call them stable)
