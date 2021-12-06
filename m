From: "RickyGrassmuck" <RickyGrassmuck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_2: init at 1.2.2
Date: Mon, 06 Dec 2021 18:03:23 +0000
Message-ID: <146565.rc763247227@nixpkgs.nixlore.dev>
In-Reply-To: <146565.rc762096347@nixpkgs.nixlore.dev>
References: <146565@nixpkgs.nixlore.dev> <146565.rc762096347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146565#discussion_r763247227
X-GitHub-Login: RickyGrassmuck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7935,7 +7935,7 @@ with pkgs;
>  
>    noip = callPackage ../tools/networking/noip { };
>  
> -  nomad = nomad_1_1;
> +  nomad = nomad_1_2;

I tend to agree, though now that i'm looking at it, I don't think the 1.2 point release is like their previous point releases. There are security changes in 1.2 (See 1.2.1 and 1.2.2 (release notes)[https://github.com/hashicorp/nomad/releases] that have not been backported to 1.1.x which makes me think that 1.1 is not gonna get the long term support like we saw with 0.12.
