From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sat, 17 Jul 2021 11:05:10 +0000
Message-ID: <130380.rc671672593@nixpkgs.nixlore.dev>
In-Reply-To: <130380.patch.ceedbf92c095@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev> <130380.patch.ceedbf92c095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r671672593
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/desktop/gala/default.nix b/pkgs/desktops/pantheon/desktop/gala/default.nix
> @@ -70,18 +71,6 @@ stdenv.mkDerivation rec {
> [...]
> -    # https://github.com/elementary/gala/pull/869
> -    # build failure in vala 0.48.7
> -    # https://github.com/elementary/gala/pull/869#issuecomment-657147695
> -    (fetchpatch {
> -      url = "https://github.com/elementary/gala/commit/85d290c75eaa147b704ad34e6c67498071707ee8.patch";
> -      sha256 = "19jkvmxidf453qfrxkvi35igxzfz2cm8srwkabvyn9wyd1yhiw0l";
> -    })
> -    ./plugins-dir.patch

Was this accidentally removed? How will the plug-ins work without this?
