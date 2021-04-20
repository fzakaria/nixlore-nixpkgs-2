From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: fix x86_64-darwin build
Date: Tue, 20 Apr 2021 07:27:18 +0000
Message-ID: <119923.c823044445@nixpkgs.nixlore.dev>
In-Reply-To: <119923@nixpkgs.nixlore.dev>
References: <119923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119923#issuecomment-823044445
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119923` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked broken and skipped:

- belcard
- belle-sip
- belr
- bzrtp
- dolphinEmuMaster
- gauche
- lime
- ortp

  6 packages failed to build:

- haxe (haxe_4_2)
- hxcpp (haxePackages.hxcpp)
- haxePackages.hxcs
- haxePackages.hxjava
- haxePackages.hxnodejs_4
- haxe_4_1

  10 packages built:

- gaucheBootstrap
- haxe_3_2
- haxe_3_4
- haxe_4_0
- hiawatha
- mbedtls
- neko
- privoxy
- shadowsocks-libev
- yojimbo

(All 6 build failures are unrelated to this PR.)
