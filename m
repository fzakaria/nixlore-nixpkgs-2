From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fixes for cross-compilation
Date: Tue, 16 Aug 2022 09:50:37 +0000
Message-ID: <186564.rc946564163@nixpkgs.nixlore.dev>
In-Reply-To: <186564.rc945709703@nixpkgs.nixlore.dev>
References: <186564@nixpkgs.nixlore.dev> <186564.rc945709703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186564#discussion_r946564163
X-GitHub-Login: Artturin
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

added support for nativeBuildInputs in https://github.com/NixOS/nixpkgs/commit/3bfda6b18db43278f240d6598ba048c29375ec98
