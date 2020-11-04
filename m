From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-language-server: init at 0.48.1
Date: Wed, 04 Nov 2020 02:49:30 +0000
Message-ID: <102664.c721481803@nixpkgs.nixlore.dev>
In-Reply-To: <102664@nixpkgs.nixlore.dev>
References: <102664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102664#issuecomment-721481803
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 102664` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 1 package failed to build:
> 
> ```
> Found ninja-1.10.1 at /nix/store/ba77flp1iya22w2v7yih1vwz8z4zwdnb-ninja-1.10.1/bin/ninja
> Using 'STRIP' from environment with value: 'strip'
> Using 'STRIP' from environment with value: 'strip'
> meson: enabled parallel building
> @nix { "action": "setPhase", "phase": "buildPhase" }
> building
> build flags: -j8 -l8
> ^M[0/34] Generating vala-language-server.1 with a custom commandninja: fatal: posix_spawn: No such file or directory
> ```

Interesting, it passed on ofborg. Will try to reproduce
