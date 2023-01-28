From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using the `llmvPkgs_15.stdenv` toolchain
Date: Sat, 28 Jan 2023 17:02:34 +0000
Message-ID: <213144.c1407440752@nixpkgs.nixlore.dev>
In-Reply-To: <213144@nixpkgs.nixlore.dev>
References: <213144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213144#issuecomment-1407440752
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also don't add unwrapped toolchain parts in buildInputs this can only break stuff. The nix way is to provide a modified stdenv, but adding stuff on top of stdenv does not work.
