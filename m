From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 247.6 -> 248
Date: Wed, 21 Apr 2021 16:32:45 +0000
Message-ID: <119790.rc617706855@nixpkgs.nixlore.dev>
In-Reply-To: <119790.patch.aa1eaeb674fd@nixpkgs.nixlore.dev>
References: <119790@nixpkgs.nixlore.dev> <119790.patch.aa1eaeb674fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119790#discussion_r617706855
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -318,6 +325,7 @@ stdenv.mkDerivation {
>      "-Dloadkeys-path=${kbd}/bin/loadkeys"
>      "-Dsetfont-path=${kbd}/bin/setfont"
>      "-Dtty-gid=3" # tty in NixOS has gid 3
> +    "-Dlog-trace=true"

This should be in a separate commit.
