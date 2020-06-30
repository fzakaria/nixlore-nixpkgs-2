From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arpack fails to build with exit code 2
Date: Tue, 30 Jun 2020 14:59:28 +0000
Message-ID: <89215.c651849853@nixpkgs.nixlore.dev>
In-Reply-To: <89215@nixpkgs.nixlore.dev>
References: <89215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89215#issuecomment-651849853
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here:

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.2.0, macOS 10.15.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixpkgs-20.09pre221715.5f814bf9cc4"`
 - channels(jfelice): `"darwin"`
 - nixpkgs: `/Users/jfelice/src/dotfiles/nixpkgs`

This prevents installing GNU octave on MacOS.
