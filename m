From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.24.0 -> 0.24.1
Date: Fri, 21 Jan 2022 16:42:50 +0000
Message-ID: <155523.c1018676429@nixpkgs.nixlore.dev>
In-Reply-To: <155523@nixpkgs.nixlore.dev>
References: <155523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155523#issuecomment-1018676429
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we get:

```session
$ tree -ah /nix/store/nac9ik5yqyra8i9bb9mk1ppmwx1irg05-p11-kit-0.24.1
result
├── [4.0K]  etc
│   └── [4.0K]  pkcs11
│       └── [ 390]  pkcs11.conf.example
├── [4.0K]  lib
│   ├── [ 981]  libp11-kit.la
│   ├── [  19]  libp11-kit.so -> libp11-kit.so.0.3.0
│   ├── [  19]  libp11-kit.so.0 -> libp11-kit.so.0.3.0
│   ├── [1.6M]  libp11-kit.so.0.3.0
│   ├── [  19]  p11-kit-proxy.so -> libp11-kit.so.0.3.0
│   └── [4.0K]  pkcs11
│       ├── [1003]  p11-kit-client.la
│       ├── [1.5M]  p11-kit-client.so
│       ├── [ 997]  p11-kit-trust.la
│       └── [284K]  p11-kit-trust.so
├── [4.0K]  libexec
│   └── [4.0K]  p11-kit
│       ├── [ 37K]  p11-kit-remote
│       ├── [ 56K]  p11-kit-server
│       └── [1.2K]  trust-extract-compat
└── [4.0K]  share
    └── [4.0K]  p11-kit
        └── [4.0K]  modules
            └── [ 902]  p11-kit-trust.module
```


```session
$ tree -ah /nix/store/i71ck2pag03cwgqx3q51n1adqyiqp6va-p11-kit-0.24.1-dev
/nix/store/i71ck2pag03cwgqx3q51n1adqyiqp6va-p11-kit-0.24.1-dev
├── [4.0K]  include
│   └── [4.0K]  p11-kit-1
│       └── [4.0K]  p11-kit
│           ├── [3.6K]  deprecated.h
│           ├── [5.6K]  iter.h
│           ├── [5.1K]  p11-kit.h
│           ├── [4.8K]  pin.h
│           ├── [ 55K]  pkcs11.h
│           ├── [7.6K]  pkcs11x.h
│           ├── [2.4K]  remote.h
│           └── [8.1K]  uri.h
├── [4.0K]  lib
│   └── [4.0K]  pkgconfig
│       └── [1.1K]  p11-kit-1.pc
└── [4.0K]  nix-support
    └── [ 122]  propagated-build-inputs
```


```session
$ tree -ah /nix/store/206im4sv4l4bn3c7fym5clw6973ypw5z-p11-kit-0.24.1-bin/
/nix/store/206im4sv4l4bn3c7fym5clw6973ypw5z-p11-kit-0.24.1-bin/
├── [4.0K]  bin
│   ├── [ 43K]  p11-kit
│   └── [212K]  trust
└── [4.0K]  share
    ├── [4.0K]  bash-completion
    │   └── [4.0K]  completions
    │       ├── [ 520]  p11-kit
    │       └── [2.0K]  trust
    └── [4.0K]  man
        ├── [4.0K]  man1
        │   └── [2.5K]  trust.1.gz
        ├── [4.0K]  man5
        │   └── [3.0K]  pkcs11.conf.5.gz
        └── [4.0K]  man8
            └── [1.5K]  p11-kit.8.gz
```
