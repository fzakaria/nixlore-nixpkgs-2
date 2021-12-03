From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_2: init at 1.2.2
Date: Fri, 03 Dec 2021 16:52:40 +0000
Message-ID: <146565.rc762096347@nixpkgs.nixlore.dev>
In-Reply-To: <146565.patch.b4ce992d9d33@nixpkgs.nixlore.dev>
References: <146565@nixpkgs.nixlore.dev> <146565.patch.b4ce992d9d33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146565#discussion_r762096347
X-GitHub-Login: endocrimes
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

I usually would wait until .3 .4 or so before doing this - early nomad builds tend to be a liiitle risky to adopt
