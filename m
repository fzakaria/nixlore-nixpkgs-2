From: "osintowl" <osintowl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] synergy: 1.13.1.41 -> 1.14.1.32
Date: Thu, 04 Nov 2021 22:13:15 +0000
Message-ID: <144267.rc743239291@nixpkgs.nixlore.dev>
In-Reply-To: <144267.rc741390470@nixpkgs.nixlore.dev>
References: <144267@nixpkgs.nixlore.dev> <144267.rc741390470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144267#discussion_r743239291
X-GitHub-Login: osintowl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/synergy/default.nix b/pkgs/applications/misc/synergy/default.nix
> @@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = lib.optional (!withGUI) "-DSYNERGY_BUILD_LEGACY_GUI=OFF";

I added a question on the nativeBuildInputs section, does adding pkg-config there break this? Net sure where or how this is failing.
