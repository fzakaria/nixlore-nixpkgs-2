From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pipewire: 0.3.56 -> 0.3.57
Date: Sat, 03 Sep 2022 14:08:12 +0000
Message-ID: <189591.r1095511033@nixpkgs.nixlore.dev>
In-Reply-To: <189591@nixpkgs.nixlore.dev>
References: <189591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189591#pullrequestreview-1095511033
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

libcamera
- no longer needs boost: https://github.com/libcamera-org/libcamera/commit/c1597f989654618f782012104f547b367082fa3e
- replaces sdl_image by libjpeg: https://github.com/libcamera-org/libcamera/commit/dc1f4a91dfefa9f86202ab148e05fb901b6e3e73 (not sure why we do not have that)
- we can use openssl instead of gnutls: https://github.com/libcamera-org/libcamera/commit/12f48aa65e45a50bba6df07db56b77ccfbdb3f77 (not sure if it makes sense)

pipewire: changes look okay
