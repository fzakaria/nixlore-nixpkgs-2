From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libressl: 3.4.0 -> 3.4.1, libressl_3_2: 3.2.5 -> 3.2.7, fix generated pkg-config files
Date: Mon, 01 Nov 2021 09:59:21 +0000
Message-ID: <142232.c956090458@nixpkgs.nixlore.dev>
In-Reply-To: <142232@nixpkgs.nixlore.dev>
References: <142232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142232#issuecomment-956090458
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What macos version and do you have the sandbox enabled?

macOS Big Sur 11.6.1.

I don't have nix sandbox enabled in `nix.conf`. Confirmed by running:
```
❯ nix-build --no-out-link -E 'import <nixpkgs/pkgs/tools/nix/info/sandbox.nix>' 2> /dev/null
/nix/store/lzvmhg6xadsqrrl70wxzh5m5jxj3sj0q-diagnostics-sandbox
```
