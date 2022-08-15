From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes for cross-compilation
Date: Mon, 15 Aug 2022 13:07:18 +0000
Message-ID: <186564.rc945709703@nixpkgs.nixlore.dev>
In-Reply-To: <186564.patch.211fdaa087a9@nixpkgs.nixlore.dev>
References: <186564@nixpkgs.nixlore.dev> <186564.patch.211fdaa087a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186564#discussion_r945709703
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wpscan/default.nix b/pkgs/tools/security/wpscan/default.nix
> @@ -9,9 +9,7 @@ bundlerApp {
>    gemdir = ./.;
>    exes = [ "wpscan" ];
>  
> -  buildInputs = [
> -    makeWrapper
> -  ];
> +  nativeBuildInputs = [ makeWrapper ];

Please revert
