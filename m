From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] draco: 1.4.1 -> 1.4.3
Date: Sat, 30 Oct 2021 01:16:24 +0000
Message-ID: <143782.r793523873@nixpkgs.nixlore.dev>
In-Reply-To: <143782@nixpkgs.nixlore.dev>
References: <143782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143782#pullrequestreview-793523873
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
1 package built:
draco
```

postInstall looks good:

```
/nix/store/n50fl3waziy1h0wxhaisrfr0i41y8nsd-draco-1.4.3/
├── bin
│   ├── draco_decoder -> draco_decoder-1.4.3
│   ├── draco_decoder-1.4.3
│   ├── draco_encoder -> draco_encoder-1.4.3
│   └── draco_encoder-1.4.3
├── include
│   └── draco
│       ├── animation
│       ├── attributes
│       ├── compression
│       ├── core
│       ├── draco_features.h
│       ├── io
│       ├── mesh
│       ├── metadata
│       ├── point_cloud
│       └── unity
├── lib
│   ├── libdraco.a
│   ├── libdracodec_unity.so
│   └── pkgconfig
│       └── draco.pc
└── share
    └── cmake
        └── draco-config.cmake
```

Reviewed-by: fabianhjr <fabianhjr@users.noreply.github.com>
