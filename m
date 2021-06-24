From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] p4est, p4est-sc: init at current prev3-develop tip
Date: Thu, 24 Jun 2021 19:38:50 +0000
Message-ID: <128015.rc658231644@nixpkgs.nixlore.dev>
In-Reply-To: <128015.r692142750@nixpkgs.nixlore.dev>
References: <128015@nixpkgs.nixlore.dev> <128015.r692142750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128015#discussion_r658231644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/p4est-sc/default.nix b/pkgs/development/libraries/p4est-sc/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +  mpiSupport = p4est-sc-mpiSupport;
> +in
> +stdenv.mkDerivation {
> +  pname = "p4est-sc${dbg}-prev3-develop";
> +  version = "2021-06-14";
> +
> +  # fetch an untagged snapshot of the prev3-develop branch
> +  src = fetchgit {

Please use fetchFromGitHub.
