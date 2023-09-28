From: "Smona" <Smona@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio3: 3.3.7 -> 3.3.11
Date: Thu, 28 Sep 2023 09:03:00 +0000
Message-ID: <257800.rc1339781954@nixpkgs.nixlore.dev>
In-Reply-To: <257800.patch.51adf05fcf29@nixpkgs.nixlore.dev>
References: <257800@nixpkgs.nixlore.dev> <257800.patch.51adf05fcf29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257800#discussion_r1339781954
X-GitHub-Login: Smona
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix
> @@ -36,11 +36,8 @@ stdenv.mkDerivation rec {
>      cp -r opt/bitwig-studio $out/libexec
>      ln -s $out/libexec/bitwig-studio $out/bin/bitwig-studio
>      cp -r usr/share $out/share
> -    substitute usr/share/applications/bitwig-studio.desktop \
> -      $out/share/applications/bitwig-studio.desktop \
> -      --replace /usr/bin/bitwig-studio $out/bin/bitwig-studio

bitwig fixed their desktop file, so this is no longer necessary.
