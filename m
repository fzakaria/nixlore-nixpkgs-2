From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {re3,reVC,reLCS}: init at unstable-2021-09-03
Date: Wed, 14 Jul 2021 08:49:12 +0000
Message-ID: <130089.rc669418161@nixpkgs.nixlore.dev>
In-Reply-To: <130089.rc669134985@nixpkgs.nixlore.dev>
References: <130089@nixpkgs.nixlore.dev> <130089.rc669134985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130089#discussion_r669418161
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/re3/default.nix b/pkgs/games/re3/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  lcs = callPackage ./base.nix rec {
> +    pname = "reLCS";
> +    version = "unstable-2021-07-12";
> +
> +    src = fetchFromGitHub {
> +      repo = "re3";
> +      owner = "GTAmodding";
> +      rev = "6f0f9d7d695056575120ff49cc01297419c0d0e4";

Now I think this is clearer with the real branch names
