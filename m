From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: 1.1.1 -> 1.2.0
Date: Tue, 04 Aug 2020 15:58:33 +0000
Message-ID: <94667.rc465157750@nixpkgs.nixlore.dev>
In-Reply-To: <94667@nixpkgs.nixlore.dev>
References: <94667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94667#discussion_r465157750
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
> @@ -10,6 +10,7 @@ let mkPrefetchScript = tool: src: deps:
>  
>      dontUnpack = true;
>  
> +    # TODO: nix-hash doesn’t need the whole nix closure bullshit

I guess this was added by accident, right?
