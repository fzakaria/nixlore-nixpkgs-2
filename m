From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Tue, 23 Nov 2021 23:16:27 +0000
Message-ID: <144779.rc755579407@nixpkgs.nixlore.dev>
In-Reply-To: <144779.rc748595401@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev> <144779.rc748595401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#discussion_r755579407
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -418,7 +418,7 @@ stdenv.mkDerivation {
>      "-Dnetworkd=${lib.boolToString withNetworkd}"
>      "-Doomd=${lib.boolToString withOomd}"
>      "-Dpolkit=${lib.boolToString withPolkit}"
> -    "-Dcryptsetup=${lib.boolToString withCryptsetup}"
> +    "-Dlibcryptsetup=${lib.boolToString withCryptsetup}"

Doesn't look like systemd ever had a "cryptsetup" option, only "libcryptsetup".
