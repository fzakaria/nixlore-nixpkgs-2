From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiofile: fix static build
Date: Thu, 12 Nov 2020 01:48:52 +0000
Message-ID: <103270.rc521766364@nixpkgs.nixlore.dev>
In-Reply-To: <103270.rc521634856@nixpkgs.nixlore.dev>
References: <103270@nixpkgs.nixlore.dev> <103270.rc521634856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103270#discussion_r521766364
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audiofile/default.nix b/pkgs/development/libraries/audiofile/default.nix
> @@ -28,6 +29,21 @@ stdenv.mkDerivation rec {
>    # fix build with gcc9
>    NIX_CFLAGS_LINK = lib.optional (stdenv.system == "i686-linux") "-lgcc";

Thanks! done
