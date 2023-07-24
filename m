From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.discordpy: fix libopus path on Darwin
Date: Mon, 24 Jul 2023 20:51:37 +0000
Message-ID: <243765.c1648596341@nixpkgs.nixlore.dev>
In-Reply-To: <243765@nixpkgs.nixlore.dev>
References: <243765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243765#issuecomment-1648596341
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 243765` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- python310Packages.discordpy
- python310Packages.discordpy.dist
- python311Packages.discordpy
- python311Packages.discordpy.dist
```sh
$ tree /nix/store/47y0r8swcngkh49vv9imk2n8pz4s30yw-libopus-1.4
/nix/store/47y0r8swcngkh49vv9imk2n8pz4s30yw-libopus-1.4
└── lib
    ├── libopus.0.dylib
    └── libopus.dylib -> libopus.0.dylib
```
Result of `nixpkgs-review pr 243765` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- python310Packages.discordpy
- python310Packages.discordpy.dist
- python311Packages.discordpy
- python311Packages.discordpy.dist
```sh
$ tree /nix/store/gkviniiy5h717lwqhb3kv29v3blbq77v-libopus-1.4
/nix/store/gkviniiy5h717lwqhb3kv29v3blbq77v-libopus-1.4
└── lib
    ├── libopus.so -> libopus.so.0
    ├── libopus.so.0 -> libopus.so.0.9.0
    └── libopus.so.0.9.0
```
