From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad_1_2: init at 1.2.2
Date: Mon, 06 Dec 2021 20:34:34 +0000
Message-ID: <146565.rc763369516@nixpkgs.nixlore.dev>
In-Reply-To: <146565.rc762096347@nixpkgs.nixlore.dev>
References: <146565@nixpkgs.nixlore.dev> <146565.rc762096347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146565#discussion_r763369516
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

The 1.2.2 bug fix was for a bug introduced in 1.2.x, and the 1.2.1 CVE was also fixed in 1.1.8, but didn't get a GH release (just a tag/all the other stuff)
