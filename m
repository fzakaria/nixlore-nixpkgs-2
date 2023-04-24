From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: set nixpkgs=${pkgs.path} when in pure eval mode
Date: Mon, 24 Apr 2023 17:46:08 +0000
Message-ID: <227910.c1520583326@nixpkgs.nixlore.dev>
In-Reply-To: <227910@nixpkgs.nixlore.dev>
References: <227910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227910#issuecomment-1520583326
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Toggling default options based on `pure-eval` option introduces more impurity. Note that `pure-eval` is an option configurable in `nix.conf`, override-able in command line, and is not tied with flake at all.
