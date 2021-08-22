From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Added checks for new addon behaviour since v91
Date: Sun, 22 Aug 2021 19:58:54 +0000
Message-ID: <133504.rc693549313@nixpkgs.nixlore.dev>
In-Reply-To: <133504.patch.d031843a1eee@nixpkgs.nixlore.dev>
References: <133504@nixpkgs.nixlore.dev> <133504.patch.d031843a1eee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133504#discussion_r693549313
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -109,6 +110,10 @@ subsonic-compatible api. Available as [navidrome](#opt-services.navidrome.enable
>  
>  - The `staticjinja` package has been upgraded from 1.0.4 to 4.1.0
>  
> +- Firefox v91 does not support addons with invalid signature anymore. Firefox ESR needs to be used for nix addon support.
> +
> +- The `staticjinja` package has been upgraded from 1.0.4 to 3.0.1

Stray change.
