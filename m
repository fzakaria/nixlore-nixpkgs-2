From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bitlbee-facebook: Add agent version bump patch
Date: Thu, 11 Feb 2021 16:01:38 +0000
Message-ID: <112760.rc574621135@nixpkgs.nixlore.dev>
In-Reply-To: <112760.patch.049747374276@nixpkgs.nixlore.dev>
References: <112760@nixpkgs.nixlore.dev> <112760.patch.049747374276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112760#discussion_r574621135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix b/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix
> @@ -12,6 +12,10 @@ stdenv.mkDerivation rec {
>      sha256 = "1yjhjhk3jzjip13lq009vlg84lm2lzwhac5jy0aq3vkcz6rp94rc";
>    };
>  
> +  # TODO: This patch should be included with the next release after v1.2.1
> +  #       these lines and the patch should be removed when this happens.
> +  patches = [ ./0001-Bump-the-FB_ORCA_AGENT-version-once-again-208.patch ];

Can you use fetchpatch to fetch the two commits instead?
