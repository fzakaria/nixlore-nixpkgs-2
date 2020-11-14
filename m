From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc_unpacker: init at b9843a1
Date: Sat, 14 Nov 2020 08:58:05 +0000
Message-ID: <97028.rc523396404@nixpkgs.nixlore.dev>
In-Reply-To: <97028.patch.302cbf171c9e@nixpkgs.nixlore.dev>
References: <97028@nixpkgs.nixlore.dev> <97028.patch.302cbf171c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97028#discussion_r523396404
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/arc_unpacker/default.nix b/pkgs/tools/archivers/arc_unpacker/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "arc_unpacker-unstable";
> +  version = "2019-01-28";
> +
> +  src = fetchFromGitHub {
> +    owner = "vn-tools";
> +    repo = pname;
> +    # the latest release (0.11) doesn't build

Since we need another iteration anyway, please add a link to the upstream issue in the comment.
