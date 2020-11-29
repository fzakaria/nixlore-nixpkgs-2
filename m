From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: add update script
Date: Sun, 29 Nov 2020 01:54:27 +0000
Message-ID: <105296.rc532129960@nixpkgs.nixlore.dev>
In-Reply-To: <105296.rc532125313@nixpkgs.nixlore.dev>
References: <105296@nixpkgs.nixlore.dev> <105296.rc532125313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105296#discussion_r532129960
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/versions.json b/pkgs/games/factorio/versions.json
> @@ -0,0 +1,58 @@
> +{
> +  "x86_64-linux": {
> +    "alpha": {

The "release branch" (or "build type") is named "alpha" still, even though the game is now released - this is the actual game, with all graphics, etc. included.

The "alpha" build type/release branch has two versions - experimental, and stable - of which experimental is usually expected to eventually end up in stable once it's, well, stabilised.
