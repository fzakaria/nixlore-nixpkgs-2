From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Tue, 23 Nov 2021 23:13:49 +0000
Message-ID: <144779.rc755577004@nixpkgs.nixlore.dev>
In-Reply-To: <144779.rc748596701@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev> <144779.rc748596701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#discussion_r755577004
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -456,7 +456,6 @@ stdenv.mkDerivation {
>      "-Dsysvinit-path="
>      "-Dsysvrcnd-path="
>  
> -    "-Dkill-path=${coreutils}/bin/kill"

[They implemented kill inside systemd.](https://github.com/systemd/systemd/commit/9a85778412fa3e3f8d4561064131ba69f3259b28)

Identified with `git log -pG kill-path` in the systemd repo.
