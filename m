From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] spidermonkey_91: remove platform restriction
Date: Tue, 31 May 2022 23:38:27 +0000
Message-ID: <172376.rc886211108@nixpkgs.nixlore.dev>
In-Reply-To: <172376.rc886188811@nixpkgs.nixlore.dev>
References: <172376@nixpkgs.nixlore.dev> <172376.rc886188811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172376#discussion_r886211108
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/spidermonkey/91.nix b/pkgs/development/interpreters/spidermonkey/91.nix
> @@ -39,12 +41,11 @@ stdenv.mkDerivation rec {
>      perl
>      pkg-config
>      python3
> -    rust-cbindgen

It's not supposed to be necessary according to the [configure](https://github.com/mozilla/gecko-dev/blob/cc03ccd836330833a8d20fa764f780bd5835477e/build/moz.configure/bindgen.configure#L9) and seems to be marked broken in darwin.
