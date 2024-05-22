From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] musl: 1.2.3 -> 1.2.5
Date: Wed, 22 May 2024 09:55:10 +0000
Message-ID: <229439.c2124376288@nixpkgs.nixlore.dev>
In-Reply-To: <229439@nixpkgs.nixlore.dev>
References: <229439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229439#issuecomment-2124376288
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some rust programs are still broken?

```
   Compiling wgautomesh v0.1.0 (/build/source)
error: linking with `/nix/store/w90awkmiclfkryafwczz05dzah3d553k-armv7l-unknown-linux-musleabihf-gcc-wrapper-13.2.0/bin/armv7l-unknown-linux-musleabihf-cc` failed: exit status: 1
[...]
  |
  = note: /nix/store/33q0sjdwn8razm4dds94bzqkhm9q0g4n-armv7l-unknown-linux-musleabihf-binutils-2.41/bin/armv7l-unknown-linux-musleabihf-ld: /build/source/target/armv7-unknown-linux-musleabihf/release/deps/libgetrandom-a142f84e6b80c41b.rlib(getrandom-a142f84e6b80c41b.getrandom.249c8394be21b431-cgu.0.rcgu.o): in function `getrandom::getrandom':
          getrandom.249c8394be21b431-cgu.0:(.text._ZN9getrandom9getrandom17hcb85645c7b8dd976E+0x184): undefined reference to `open64'
          /nix/store/33q0sjdwn8razm4dds94bzqkhm9q0g4n-armv7l-unknown-linux-musleabihf-binutils-2.41/bin/armv7l-unknown-linux-musleabihf-ld: getrandom.249c8394be21b431-cgu.0:(.text._ZN9getrandom9getrandom17hcb85645c7b8dd976E+0x224): undefined reference to `open64'
          collect2: error: ld returned 1 exit status
          
```
