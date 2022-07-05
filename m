From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Add patch to fix 9p support on Darwin
Date: Tue, 05 Jul 2022 17:36:29 +0000
Message-ID: <180221.rc914039223@nixpkgs.nixlore.dev>
In-Reply-To: <180221.patch.b0bffdd36fc2@nixpkgs.nixlore.dev>
References: <180221@nixpkgs.nixlore.dev> <180221.patch.b0bffdd36fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180221#discussion_r914039223
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -115,8 +115,13 @@ stdenv.mkDerivation rec {
>        url = "https://gitlab.com/raboof/qemu/-/commit/3fb5e8fe4434130b1167a995b2a01c077cca2cd5.patch";
>        sha256 = "sha256-evzrN3i4ntc/AFG0C0rezQpQbWcnx74nXO+5DLErX8o=";
>      })
> +    # fix 9p on macOS host, landed in master

Patch names (using e.g. `name = "foo.patch";`) are generally better than comments.
