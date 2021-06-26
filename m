From: "cburstedde" <cburstedde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] p4est, p4est-sc: init at current prev3-develop tip
Date: Sat, 26 Jun 2021 15:12:57 +0000
Message-ID: <128015.rc659179056@nixpkgs.nixlore.dev>
In-Reply-To: <128015.rc658230528@nixpkgs.nixlore.dev>
References: <128015@nixpkgs.nixlore.dev> <128015.rc658230528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128015#discussion_r659179056
X-GitHub-Login: cburstedde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/p4est/default.nix b/pkgs/development/libraries/p4est/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  dbg = if debugEnable then "-dbg" else "";
> +in
> +stdenv.mkDerivation {
> +  pname = "p4est${dbg}-prev3-develop";
> +  version = "2021-06-22";
> +
> +  # fetch an untagged snapshot of the prev3-develop branch
> +  src = fetchgit {

> Please use fetchFromGitHub.

Done.
