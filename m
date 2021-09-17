From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: fix gcc-11 build by disabling a warning
Date: Fri, 17 Sep 2021 05:46:29 +0000
Message-ID: <138202.c921516646@nixpkgs.nixlore.dev>
In-Reply-To: <138202@nixpkgs.nixlore.dev>
References: <138202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138202#issuecomment-921516646
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138202` at e907e6d8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages skipped due to time constraints:

- belle-sip
- dolphinEmu
- dolphinEmuMaster
- haxePackages.hxcs
- haxePackages.hxjava
- haxe_3_2
- haxe_3_4
- haxe_4_0
- haxe_4_1
- liblinphone
- ...

  21 packages built successfully:

- bctoolbox
- belcard
- belr
- bzrtp
- dislocker
- gauche
- gaucheBootstrap
- haxe (haxe_4_2)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxnodejs_4
- hiawatha
- mbedtls
- mediastreamer
- mediastreamer-openh264
- msilbc
- neko
- ortp
- privoxy
- shadowsocks-libev
- trx
- yojimbo

--------

Result of `nixpkgs-review pr 138202` at dbc2757d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- obs-studio-plugins.obs-ndi

  2 packages failed to build:

- haxe_3_2 <https://gist.github.com/00787908586505399f9b369e44829ad7>
- haxe_3_4 <https://gist.github.com/004153a801943301f2f12c78a31fcabf>

  1 package skipped due to time constraints:

- obs-studio

  28 packages built successfully:

- bctoolbox
- belcard
- belle-sip
- belr
- bzrtp
- dislocker
- gauche
- gaucheBootstrap
- haxe (haxe_4_2)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_0
- haxe_4_1
- hiawatha
- liblinphone
- lime
- linphone
- mbedtls
- mediastreamer
- mediastreamer-openh264
- msilbc
- neko
- ortp
- privoxy
- shadowsocks-libev
- trx

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
