From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: 1.1.1 -> 1.2.0
Date: Tue, 04 Aug 2020 16:53:53 +0000
Message-ID: <94667.rc465192710@nixpkgs.nixlore.dev>
In-Reply-To: <94667.rc465157750@nixpkgs.nixlore.dev>
References: <94667@nixpkgs.nixlore.dev> <94667.rc465157750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94667#discussion_r465192710
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
> @@ -10,6 +10,7 @@ let mkPrefetchScript = tool: src: deps:
>  
>      dontUnpack = true;
>  
> +    # TODO: nix-hash doesn’t need the whole nix closure bullshit

yep, that wasn’t intended for public eyes :P
