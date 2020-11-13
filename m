From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc_unpacker: init at b9843a1
Date: Fri, 13 Nov 2020 19:12:10 +0000
Message-ID: <97028.rc523169080@nixpkgs.nixlore.dev>
In-Reply-To: <97028.patch.302cbf171c9e@nixpkgs.nixlore.dev>
References: <97028@nixpkgs.nixlore.dev> <97028.patch.302cbf171c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97028#discussion_r523169080
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/arc_unpacker/default.nix b/pkgs/tools/archivers/arc_unpacker/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "arc_unpacker";
> +  version = "unstable-2019-01-28";
> +
> +  src = fetchFromGitHub {
> +    owner = "vn-tools";
> +    repo = pname;

`repo = pname` is a bit of a pet-peeve of mine, since those two attributes often change independently of each other and don't really capture the same "concept". That's nitpicking on a very high level though, and we don't have an established rulebook for these things. So feel free to ignore this part of the review.
