From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] GCC11 Fixes
Date: Sun, 24 Apr 2022 02:52:43 +0000
Message-ID: <169978.rc857057675@nixpkgs.nixlore.dev>
In-Reply-To: <169978.patch.2b730c8d5c26@nixpkgs.nixlore.dev>
References: <169978@nixpkgs.nixlore.dev> <169978.patch.2b730c8d5c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169978#discussion_r857057675
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/enblend-enfuse/default.nix b/pkgs/tools/graphics/enblend-enfuse/default.nix
> @@ -1,26 +1,39 @@
> [...]
> -  version = "4.2";
> +  version = "unstable-2022-03-06";
>  
> -  src = fetchurl {
> -    url = "mirror://sourceforge/enblend/${pname}-${version}.tar.gz";
> -    sha256 = "0j5x011ilalb47ssah50ag0a4phgh1b0wdgxdbbp1gcyjcjf60w7";
> +  src = fetchzip {
> +    url = "https://sourceforge.net/code-snapshots/hg/e/en/enblend/code/enblend-code-0f423c72e51872698fe2985ca3bd453961ffe4e0.zip";

This is a 404 for me.
