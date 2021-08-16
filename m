From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catgirl: 1.9 -> 1.9a
Date: Mon, 16 Aug 2021 19:05:36 +0000
Message-ID: <134285.rc689787753@nixpkgs.nixlore.dev>
In-Reply-To: <134285.patch.47e26ef47c73@nixpkgs.nixlore.dev>
References: <134285@nixpkgs.nixlore.dev> <134285.patch.47e26ef47c73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134285#discussion_r689787753
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/catgirl/default.nix b/pkgs/applications/networking/irc/catgirl/default.nix
> @@ -2,20 +2,13 @@
> [...]
>    src = fetchurl {
>      url = "https://git.causal.agency/catgirl/snapshot/${pname}-${version}.tar.gz";
> -    sha256 = "182l7yryqm1ffxqgz3i4lcnzwzpbpm2qvadddmj0xc8dh8513s0w";
> +    sha256 = "sha256-MEm5mrrWfNp+mBHFjGSOGvvfvBJ+Ho/K+mPUxzJDkV0=";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Can you also remove the now unused `fetchpatch` input while we're at it?
