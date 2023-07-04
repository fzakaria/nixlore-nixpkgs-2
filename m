From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr-102-unwrapped: 102.12.0esr -> 102.13.0esr
Date: Tue, 04 Jul 2023 15:30:07 +0000
Message-ID: <241496.rc1252168494@nixpkgs.nixlore.dev>
In-Reply-To: <241496.rc1252151926@nixpkgs.nixlore.dev>
References: <241496@nixpkgs.nixlore.dev> <241496.rc1252151926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241496#discussion_r1252168494
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -239,19 +239,6 @@ buildStdenv.mkDerivation {
> [...]
> -    })
> -  ]
> -  ++ lib.optionals (lib.versionOlder version "111") [
> -    # cherry-pick mp4parse change fixing build with Rust 1.70+
> -    # original change: https://github.com/mozilla/mp4parse-rust/commit/8b5b652d38e007e736bb442ccd5aa5ed699db100
> -    # vendored to update checksums
> -    ./mp4parse-rust-170.patch
> -  ]

Applied.
