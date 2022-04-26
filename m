From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: add gcc11 patch
Date: Tue, 26 Apr 2022 06:44:19 +0000
Message-ID: <170013.rc858336777@nixpkgs.nixlore.dev>
In-Reply-To: <170013.patch.733730eff86f@nixpkgs.nixlore.dev>
References: <170013@nixpkgs.nixlore.dev> <170013.patch.733730eff86f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170013#discussion_r858336777
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/john/default.nix b/pkgs/tools/security/john/default.nix
> @@ -70,7 +80,7 @@ stdenv.mkDerivation rec {
>    meta = {
>      description = "John the Ripper password cracker";
>      license = licenses.gpl2;

license should be `gpl2Plus`
