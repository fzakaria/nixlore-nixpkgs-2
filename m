From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supercollider: fix Qt wrapping
Date: Tue, 23 Mar 2021 11:34:39 +0000
Message-ID: <117333.rc599488676@nixpkgs.nixlore.dev>
In-Reply-To: <117333.rc599451009@nixpkgs.nixlore.dev>
References: <117333@nixpkgs.nixlore.dev> <117333.rc599451009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117333#discussion_r599488676
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
> @@ -33,11 +33,17 @@ stdenv.mkDerivation rec {
>  
>    dontWrapQtApps = true;

That'll work too, whoops. Only difference is that it'll wrap some binaries that don't use Qt in any capacity, not that it really matter I guess.
