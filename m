From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: pin webassemblyjs to 1.11.1
Date: Thu, 04 Aug 2022 11:07:09 +0000
Message-ID: <185101.rc937653612@nixpkgs.nixlore.dev>
In-Reply-To: <185101.rc937597521@nixpkgs.nixlore.dev>
References: <185101@nixpkgs.nixlore.dev> <185101.rc937597521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185101#discussion_r937653612
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11765,11 +11765,11 @@ with pkgs;
>  
>    wbox = callPackage ../tools/networking/wbox {};
>  
> -  webassemblyjs-cli = nodePackages."@webassemblyjs/cli";
> -  webassemblyjs-repl = nodePackages."@webassemblyjs/repl";
> +  webassemblyjs-cli = nodePackages."@webassemblyjs/cli-1.11.1";
> +  webassemblyjs-repl = nodePackages."@webassemblyjs/repl-1.11.1";

I am subscribed to the upstream issue (https://github.com/xtuc/webassemblyjs/issues/1132) and will remove it once fixed.
