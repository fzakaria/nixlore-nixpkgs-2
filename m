From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/command-not-found: don't suggest nix-env
Date: Sat, 02 Jan 2021 11:04:38 +0000
Message-ID: <108184.c753460192@nixpkgs.nixlore.dev>
In-Reply-To: <108184@nixpkgs.nixlore.dev>
References: <108184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108184#issuecomment-753460192
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell` has its own footguns as well, such as adding a whole bunch of environment variables which come from the build environment.

But I agree, `nix-env` is worse, and considering `nix-shell` is the tool we promote on nixos.org for exactly that purpose, it's probably more suitable.
