From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Sun, 19 Nov 2023 19:25:10 +0000
Message-ID: <186462.rc1398479834@nixpkgs.nixlore.dev>
In-Reply-To: <186462.rc1397110520@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev> <186462.rc1397110520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#discussion_r1398479834
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/Bio-BigFile/default.nix b/pkgs/development/perl-modules/Bio-BigFile/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  ];
> +
> +  hardeningDisable = [ "format" ];
> +
> +  meta = with lib; {
> +    homepage = "https://metacpan.org/dist/Bio-BigFile";
> +    description = "Manipulate Jim Kent's BigWig and BigBed index files for genomic features";
> +    license = licenses.unfree;

The license is actually GPL artistic 2, I've got confused with Kent's license.
