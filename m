From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rnote, poppler: update
Date: Thu, 27 Oct 2022 15:30:00 +0000
Message-ID: <194232.c1293708841@nixpkgs.nixlore.dev>
In-Reply-To: <194232@nixpkgs.nixlore.dev>
References: <194232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194232#issuecomment-1293708841
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I tried updating rnote to [0.5.6](https://github.com/flxzt/rnote/releases/tag/v0.5.6), but I'm currently stuck here:

```
  /build/source/build/target/release/build/ink-stroke-modeler-rs-0a8136a355fe459a/out/include/ink_stroke_modeler/types.h:20:10: fatal error: 'cmath' file not found
  Error: 
    × the include_cpp! macro couldn't be expanded into Rust bindings to C++:
    │ Bindgen was unable to generate the initial .rs bindings for this file.
    │ This may indicate a parsing problem with the C++ headers.
```

Any idea what could be causing this?
