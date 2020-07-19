From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] vim-plugins: add 13 plugins
Date: Sun, 19 Jul 2020 05:54:56 +0000
Message-ID: <93449.c660592738@nixpkgs.nixlore.dev>
In-Reply-To: <93449@nixpkgs.nixlore.dev>
References: <93449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93449#issuecomment-660592738
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't seem to be this pull requests fault:
```
builder for '/nix/store/6rb7gicz0chyxw26q3w7r6ff6bkvy8ya-racerd-unstable-2019-09-02.drv' failed with exit code 101; last 10 log lines:
     |                                                           ^^

  error: aborting due to 3 previous errors

  For more information about this error, try `rustc --explain E0061`.
  error: could not compile `rustc-ap-rustc_data_structures`.

  To learn more, run the command again with --verbose.
  warning: build failed, waiting for other jobs to finish...
  error: build failed
cannot build derivation '/nix/store/0mp6w4xh9c22bj5xp7q688m5vgwc24bc-ycmd-2020-02-22.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dhymwgknb0iwyw5533a53hwjp4a2a6gy-vimplugin-YouCompleteMe-2020-07-15.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fydi7fk9gzmf5q314d58g5rmmkx43bsk-env.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
```
