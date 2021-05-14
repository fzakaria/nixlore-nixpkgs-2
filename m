From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arc-theme: 20210127 -> 20210412
Date: Fri, 14 May 2021 18:44:23 +0000
Message-ID: <122103.rc632725808@nixpkgs.nixlore.dev>
In-Reply-To: <122103.patch.bd5580a58b5d@nixpkgs.nixlore.dev>
References: <122103@nixpkgs.nixlore.dev> <122103.patch.bd5580a58b5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122103#discussion_r632725808
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/arc/default.nix b/pkgs/data/themes/arc/default.nix
> @@ -50,7 +55,7 @@ stdenv.mkDerivation rec {
>    ];

`configureFlags` aren't relevant for a meson build.
