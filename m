From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transgui: patch to circumvent v3 rpc issue
Date: Fri, 06 May 2022 06:32:08 +0000
Message-ID: <103909.rc866526171@nixpkgs.nixlore.dev>
In-Reply-To: <103909.rc866374669@nixpkgs.nixlore.dev>
References: <103909@nixpkgs.nixlore.dev> <103909.rc866374669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103909#discussion_r866526171
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transgui/default.nix b/pkgs/applications/networking/p2p/transgui/default.nix
> @@ -1,30 +1,39 @@
> [...]
> +    sha256 = "1x9wzii3q9zanpik4xc99jqsfrqch8vjmlx12jrvczxcfy51b1ba";
>    };
>  
> +  patches = [
> +    # TDDO: remove when transgui updates for transmission-daemon v3 rpc protocol
> +    (fetchpatch {
> +      url =
> +        "https://github.com/transmission-remote-gui/transgui/commit/9275c3fb877dd753a1940d1b900630cdc09a0cc2.patch";

k
