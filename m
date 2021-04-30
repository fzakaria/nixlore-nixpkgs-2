From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ffmpeg_3 -> ffmpeg patches
Date: Fri, 30 Apr 2021 06:16:39 +0000
Message-ID: <120802.rc623636492@nixpkgs.nixlore.dev>
In-Reply-To: <120802.patch.5495d6d2b2a4@nixpkgs.nixlore.dev>
References: <120802@nixpkgs.nixlore.dev> <120802.patch.5495d6d2b2a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120802#discussion_r623636492
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ppsspp/default.nix b/pkgs/misc/emulators/ppsspp/default.nix
> @@ -23,7 +23,7 @@ mkDerivation rec {
>      repo = pname;
>      rev = "v${version}";
>      fetchSubmodules = true;
> -    sha256 = "19948jzqpclf8zfzp3k7s580xfjgqcyfwlcp7x7xj8h8lyypzymx";
> +    sha256 = "sha256-vfp/vacIItlPP5dR7jzDT7oOUNFnjvvdR46yi79EJKU=";

Here is the offending line not accepting `hash`.
