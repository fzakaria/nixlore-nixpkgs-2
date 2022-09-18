From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] neovimUtils: put optional plugins in incorrect folder
Date: Sun, 18 Sep 2022 20:33:42 +0000
Message-ID: <191733.c1250382068@nixpkgs.nixlore.dev>
In-Reply-To: <191733@nixpkgs.nixlore.dev>
References: <191733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191733#issuecomment-1250382068
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this looks good to me, yet the test fails for 87637d6cfdbd0f6b519ab2ed77bcaf2ec17e581f, I am not sure why:
```
note: keeping build directory '/tmp/nix-build-test-neovim-0.7.2-with-opt-plugin.drv-2'
error: builder for '/nix/store/mldf6wx4gjcp33p288v00d2h9gkzmscv-test-neovim-0.7.2-with-opt-plugin.drv' failed with exit code 1;
       last 1 log lines:
       > 112(B>oard found, throwing error112
       For full logs, run 'nix log /nix/store/mldf6wx4gjcp33p288v00d2h9gkzmscv-test-neovim-0.7.2-with-opt-plugin.drv'.
       ```
