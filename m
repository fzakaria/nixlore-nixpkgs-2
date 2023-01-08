From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adb: switch to android-tools built from source
Date: Sun, 08 Jan 2023 19:58:57 +0000
Message-ID: <136040.c1374914749@nixpkgs.nixlore.dev>
In-Reply-To: <136040@nixpkgs.nixlore.dev>
References: <136040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136040#issuecomment-1374914749
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i had to use the platform tools folder in /nix/store to be able to use fastboot -w, otherwise, i get a "/nix/store/blah-android-tools-bla/bin/make_f2fs (exit status 1)", because it doesn't exist
