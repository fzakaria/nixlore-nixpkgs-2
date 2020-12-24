From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: switch to cmake to fix missing plug-ins
Date: Thu, 24 Dec 2020 11:32:20 +0000
Message-ID: <107465.rc548502143@nixpkgs.nixlore.dev>
In-Reply-To: <107465.patch.de1d520b58f2@nixpkgs.nixlore.dev>
References: <107465@nixpkgs.nixlore.dev> <107465.patch.de1d520b58f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107465#discussion_r548502143
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/audacity/default.nix b/pkgs/applications/audio/audacity/default.nix
> @@ -15,16 +15,8 @@ stdenv.mkDerivation rec {
> [...]
> -
> -    # we will get a (possibly harmless) warning during configure without this
> -    substituteInPlace configure \
> -      --replace /usr/bin/file ${file}/bin/file
> -  '';
> -
> -  configureFlags = [
> -    "--with-libsamplerate"

Is it intentional that this is dropped?
