From: "workadev" <workadev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Wezterm (x86-64 darwin)
Date: Thu, 31 Oct 2024 06:56:30 +0000
Message-ID: <239384.c2449159543@nixpkgs.nixlore.dev>
In-Reply-To: <239384@nixpkgs.nixlore.dev>
References: <239384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239384#issuecomment-2449159543
X-GitHub-Login: workadev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To chime in a bit I have no luck as well.

Sequoia on MBP 12,1 (x86_64-darwin), did a  nix flake update and unable to build wezterm

> error: could not compile `wezterm-ssh` (example "ssh") due to 1 previous error
       > warning: build failed, waiting for other jobs to finish...
       > warning: `config` (lib test) generated 2 warnings (2 duplicates)
       > warning: `config` (lib) generated 2 warnings
       For full logs, run 'nix log /nix/store/nq4fjpzs89i24syir96ysv4qq48k2sm2-wezterm-20240203-110809-5046fc22.drv'.
error: 1 dependencies of derivation '/nix/store/rddijl9gpirisc0x97i0vj5kcwjjhn8f-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n65vcb5r68hs61vgwddj1q24i01bg7nj-darwin-system-24.11.20241029.30c9efe+darwin5.b379bd4.drv' failed to build

However, wezterm is successfully installed using homebrew which I have inside nix.
 
- system: `"x86_64-darwin"`
- host os: `Darwin 24.1.0, macOS 10.16`
- multi-user?: `yes`
- sandbox: `no`
- version: `nix-env (Nix) 2.24.9`
- channels(root): `"nixpkgs"`
- nixpkgs: `/nix/store/y8pbnccb8bc1p8fchx7zkb0874yblrg3-source``
