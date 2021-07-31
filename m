From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nomad_1_1: 1.1.2 -> 1.1.3, nomad_0_12: drop
Date: Sat, 31 Jul 2021 11:17:00 +0000
Message-ID: <131981.rc680346467@nixpkgs.nixlore.dev>
In-Reply-To: <131981.rc679908463@nixpkgs.nixlore.dev>
References: <131981@nixpkgs.nixlore.dev> <131981.rc679908463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131981#discussion_r680346467
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/nomad/genericModule.nix b/pkgs/applications/networking/cluster/nomad/genericModule.nix
> @@ -0,0 +1,60 @@
> [...]
> +  rev = "v${version}";
> +
> +  subPackages = [ "." ];
> +
> +  src = fetchFromGitHub {
> +    owner = "hashicorp";
> +    repo = pname;
> +    inherit rev sha256;

Agreed 1000x over
