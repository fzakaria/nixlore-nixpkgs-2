From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide (darwin): fix or enable darwin build for many packages (2)
Date: Thu, 04 Mar 2021 12:18:17 +0000
Message-ID: <115051.rc587422754@nixpkgs.nixlore.dev>
In-Reply-To: <115051.rc587402474@nixpkgs.nixlore.dev>
References: <115051@nixpkgs.nixlore.dev> <115051.rc587402474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115051#discussion_r587422754
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/fanficfare/default.nix b/pkgs/tools/text/fanficfare/default.nix
> @@ -22,7 +22,7 @@ python3Packages.buildPythonApplication rec {
>      description = "Tool for making eBooks from fanfiction web sites";
>      homepage = "https://github.com/JimmXinu/FanFicFare";
>      license = licenses.gpl3;
> -    platforms = platforms.linux;
> +    platforms = platforms.unix;
>      maintainers = with maintainers; [ dwarfmaster ];
>      inherit version;

@jonringer should version be inherited?
