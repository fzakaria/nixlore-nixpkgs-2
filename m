From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymupdf: fix version incorrect cause build error
Date: Tue, 10 Aug 2021 21:58:27 +0000
Message-ID: <133399.rc686349519@nixpkgs.nixlore.dev>
In-Reply-To: <133399.patch.6a94af558bb3@nixpkgs.nixlore.dev>
References: <133399@nixpkgs.nixlore.dev> <133399.patch.6a94af558bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133399#discussion_r686349519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymupdf/nix-support.patch b/pkgs/development/python-modules/pymupdf/nix-support.patch
> @@ -0,0 +1,17 @@
> +--- a/setup.py
> ++++ b/setup.py
> +@@ -36,10 +36,14 @@ LIBRARIES = {
> +     "opensuse": OPENSUSE,
> +     "fedora": FEDORA,
> +     "alpine": ALPINE,
> ++    "nix": FEDORA,

Not sure if this is the right thing to do.
