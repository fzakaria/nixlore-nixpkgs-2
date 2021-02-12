From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bitlbee-facebook: Add agent version bump patch
Date: Fri, 12 Feb 2021 11:42:09 +0000
Message-ID: <112760.rc575165605@nixpkgs.nixlore.dev>
In-Reply-To: <112760.rc574621135@nixpkgs.nixlore.dev>
References: <112760@nixpkgs.nixlore.dev> <112760.rc574621135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112760#discussion_r575165605
X-GitHub-Login: toonn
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

Done. It's only a single commit, fyi. This doesn't include the base commit in the patch. Though I suppose it may not matter because `patch` probably ignores that anyway. Thought it might be human-friendlier though.
