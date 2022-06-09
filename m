From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: build from source
Date: Thu, 09 Jun 2022 08:20:18 +0000
Message-ID: <176998.rc893212674@nixpkgs.nixlore.dev>
In-Reply-To: <176998.patch.29ce14389a8c@nixpkgs.nixlore.dev>
References: <176998@nixpkgs.nixlore.dev> <176998.patch.29ce14389a8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176998#discussion_r893212674
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/purescript/purescript/default.nix b/pkgs/development/compilers/purescript/purescript/default.nix
> @@ -62,8 +58,8 @@ in stdenv.mkDerivation rec {
>      homepage = "https://www.purescript.org/";
>      license = licenses.bsd3;
>      maintainers = with maintainers; [ justinwoo mbbx6spp cdepillabout ];

@a-m-joseph One thing that would be a MUST for me before we merge this is for you to add yourself as a maintainer, and do things like the following:

- update this `purescript` derivation in a timely manner whenever there is a new release upstream
- respond to issues / PRs here in Nixpkgs about PureScript (although honestly there are few issues or PRs)

If you stop updating this PureScript derivation, I'd likely revert it back to just patchelf'ing the binaries (since it seems like it may be somewhat annoying to update).

I'd also like to hear @mbbx6spp's opinion about this PR.
