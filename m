From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cgit-pink: init at 1.3.0
Date: Wed, 23 Mar 2022 09:17:24 +0000
Message-ID: <165273.rc833028289@nixpkgs.nixlore.dev>
In-Reply-To: <165273.rc832802804@nixpkgs.nixlore.dev>
References: <165273@nixpkgs.nixlore.dev> <165273.rc832802804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165273#discussion_r833028289
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/cgit/pink.nix b/pkgs/applications/version-management/git-and-tools/cgit/pink.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchurl {
> +    url = "https://git.causal.agency/cgit-pink/snapshot/cgit-pink-${version}.tar.gz";
> +    sha256 = "sha256-oL46NWgqi1VqKNEt0QGBWNXbi2l7nOQDZy1aMivcWuM=";
> +  };
> +
> +  # cgit-pink is tightly coupled with git and needs a git source tree to build.
> +  # IMPORTANT: Remember to check which git version cgit-pink needs on every
> +  # version bump (look for "GIT_VER" in the top-level Makefile).

That's a really good idea!  I'd like to leave it for follow-up though, since this PR doesn't change how that works.
