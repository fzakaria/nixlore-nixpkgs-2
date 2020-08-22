From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appimage: switch to gst-plugins-base 1.0
Date: Sat, 22 Aug 2020 23:27:54 +0000
Message-ID: <93398.rc475148662@nixpkgs.nixlore.dev>
In-Reply-To: <93398.patch.0269421b7b63@nixpkgs.nixlore.dev>
References: <93398@nixpkgs.nixlore.dev> <93398.patch.0269421b7b63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93398#discussion_r475148662
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -163,7 +164,6 @@ rec {
>        SDL2_ttf
>        SDL2_mixer
>        gstreamer

Same should be likely done with gstreamer.
