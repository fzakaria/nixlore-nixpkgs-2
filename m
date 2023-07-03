From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fpattern: init at 1.9
Date: Mon, 03 Jul 2023 04:58:35 +0000
Message-ID: <240569.rc1250228131@nixpkgs.nixlore.dev>
In-Reply-To: <240569.rc1249055170@nixpkgs.nixlore.dev>
References: <240569@nixpkgs.nixlore.dev> <240569.rc1249055170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240569#discussion_r1250228131
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fpattern/default.nix b/pkgs/development/libraries/fpattern/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  version = "1.9";
> +  pname = "fpattern";
> +  outputs = [ "out" "dev" ];
> +
> +  src = fetchFromGitHub {
> +    owner = "Loadmaster";
> +    repo = finalAttrs.pname;

I disagree. The fact that half of nixpkgs is operating in a certain way does not automatically mean you should follow suit, especially when advised against by a maintainer.

What I'm suggesting is that despite any flaws present in nixpkgs, it is always more effective to make improvements at your level. This aligns with the philosophy of "thinking globally, acting locally".

I also understand that altering a system that is functioning well can be cumbersome, but as maintainers, we strive to provide the best objective guidance to contributors.

We expect that they grasp this concept.
