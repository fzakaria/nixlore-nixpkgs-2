From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc_unpacker: init at b9843a1
Date: Fri, 13 Nov 2020 20:22:44 +0000
Message-ID: <97028.rc523203115@nixpkgs.nixlore.dev>
In-Reply-To: <97028.rc523169080@nixpkgs.nixlore.dev>
References: <97028@nixpkgs.nixlore.dev> <97028.rc523169080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97028#discussion_r523203115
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

None that I can think of right now. At least in theory, this can happen if a project is moved to a fork / drop-in replacement or if a project is renamed (but not moved for legacy reasons).

There is little practical difference either way, its more about the principle. The project name and the repository name sometimes (often) happen to be the same, but they don't have to. They don't really refer to the same thing.

Are there any examples of big projects that have changed their repo together with their name you can remember? :stuck_out_tongue_closed_eyes: 

But yes, I immediately marked the comment as resolved because it is irrelevant and not completely black and white. I just couldn't help myself to leave the comment anyway ;)
