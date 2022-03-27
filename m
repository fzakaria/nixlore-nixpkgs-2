From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsq: init at 0.9.0
Date: Sun, 27 Mar 2022 13:05:23 +0000
Message-ID: <165927.rc835904918@nixpkgs.nixlore.dev>
In-Reply-To: <165927.patch.9e9ec58470b0@nixpkgs.nixlore.dev>
References: <165927@nixpkgs.nixlore.dev> <165927.patch.9e9ec58470b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165927#discussion_r835904918
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dsq/default.nix b/pkgs/tools/misc/dsq/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, buildGo118Module
> +, runCommand
> +, nix-update-script
> +, dsq
> +, diffutils
> +}:
> +
> +buildGo118Module rec {

Ideally this should be done in top-level.
