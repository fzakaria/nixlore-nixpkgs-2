From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc_unpacker: init at b9843a1
Date: Fri, 13 Nov 2020 19:20:14 +0000
Message-ID: <97028.rc523173331@nixpkgs.nixlore.dev>
In-Reply-To: <97028.rc523169080@nixpkgs.nixlore.dev>
References: <97028@nixpkgs.nixlore.dev> <97028.rc523169080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97028#discussion_r523173331
X-GitHub-Login: vikanezrimaya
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

Are there any examples of mainstream big projects having repos different than their pnames you can remember? :stuck_out_tongue_closed_eyes:
