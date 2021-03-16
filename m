From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtwebengine: use pure sandbox lib
Date: Tue, 16 Mar 2021 22:55:15 +0000
Message-ID: <116528.rc595595421@nixpkgs.nixlore.dev>
In-Reply-To: <116528.patch.e5280797c314@nixpkgs.nixlore.dev>
References: <116528@nixpkgs.nixlore.dev> <116528.patch.e5280797c314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116528#discussion_r595595421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -190,6 +186,7 @@ qtModule {
>  
>    buildInputs = optionals stdenv.isDarwin (with darwin; [

darwin shouldn't be used as an input.
