From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onagre: fix add dependencies and wrap binary
Date: Mon, 30 Oct 2023 11:11:22 +0000
Message-ID: <235072.c1784965584@nixpkgs.nixlore.dev>
In-Reply-To: <235072@nixpkgs.nixlore.dev>
References: <235072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235072#issuecomment-1784965584
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 235072` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 1 package built:

This still fails at runtime on my machine
```bash
Failed to parse theme:
Failed to open config file
Failing back to default theme
thread 'main' panicked at 'Error in Surface::configure: invalid surface', /build/cargo-vendor-dir/wgpu-0.12.0/src/backend/direct.rs:214:9
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

however, your expression here:
`nix build github:a-kenji/dotfiles/update/onagre#nixosModules.home.onagre`
works on my machine

![image](https://github.com/NixOS/nixpkgs/assets/31008330/331adac0-40e0-4e9f-8690-df4201f5e6a1)
