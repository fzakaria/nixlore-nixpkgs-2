From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzrtp: 4.4.9 -> 4.4.34
Date: Mon, 22 Mar 2021 21:39:02 +0000
Message-ID: <117282.c804413507@nixpkgs.nixlore.dev>
In-Reply-To: <117282@nixpkgs.nixlore.dev>
References: <117282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117282#issuecomment-804413507
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117282` at 5827c7ad run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- liblinphone <https://gist.github.com/7b29f1f0f12f759a68c8641bdbe327b1>
- linphone <https://gist.github.com/480aa71aab93af5af069d98862038611>

  4 packages built successfully:

- bzrtp
- mediastreamer
- mediastreamer-openh264
- msilbc

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117282` at 5827c7ad run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- bzrtp
- liblinphone
- linphone
- mediastreamer
- mediastreamer-openh264
- msilbc
