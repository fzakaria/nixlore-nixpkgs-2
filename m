From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove various packages from nativeBuildInputs
Date: Tue, 12 Apr 2022 20:14:08 +0000
Message-ID: <166605.rc848831061@nixpkgs.nixlore.dev>
In-Reply-To: <166605.patch.259fa13d5300@nixpkgs.nixlore.dev>
References: <166605@nixpkgs.nixlore.dev> <166605.patch.259fa13d5300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166605#discussion_r848831061
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
> @@ -29,7 +29,7 @@ qtModule {
>    pname = "qtwebengine";
>    qtInputs = [ qtdeclarative qtquickcontrols qtlocation qtwebchannel ];
>    nativeBuildInputs = [
> -    bison coreutils flex git gperf ninja pkg-config python2 which gn nodejs

if this is done in a separate PR then this PR won't have to target staging
