From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alliance: 5.1.1 -> unstable-2020-12-04
Date: Fri, 17 Sep 2021 12:47:05 +0000
Message-ID: <136637.rc711025557@nixpkgs.nixlore.dev>
In-Reply-To: <136637.rc711005808@nixpkgs.nixlore.dev>
References: <136637@nixpkgs.nixlore.dev> <136637.rc711005808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136637#discussion_r711025557
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/alliance/default.nix b/pkgs/applications/science/electronics/alliance/default.nix
> @@ -1,74 +1,46 @@
> [...]
> -    chmod +x $out/bin/alliance-uninstall
> +    ./autostuff
>    '';
> 
>    meta = with lib; {
> -    description = "Complete set of free CAD tools and portable libraries for VLSI design";
> -    homepage = "http://www-asim.lip6.fr/recherche/alliance/";
> +    description = "(deprecated) Complete set of free CAD tools and portable libraries for VLSI design";

I am pretty sure it is:

> We are also upgrading the complete design flow by replacing Alliance obsoleting tools by more advanced foss alternatives:
> - Yosys for logical synthesis.
> - GHDL for vhdl simulation.
