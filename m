From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: wrap in separate derivation, fixes #97250
Date: Wed, 09 Sep 2020 21:02:38 +0000
Message-ID: <97388.c689820449@nixpkgs.nixlore.dev>
In-Reply-To: <97388@nixpkgs.nixlore.dev>
References: <97388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97388#issuecomment-689820449
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be split into two top-level derivations to allow overriding (and `nix-prefetch-url -A blender-unwrapped.src`).

I think it's a good idea to have the wrapper in nixpkgs.  Writing wrappers for desktop applications is hard to do right, you need to change the desktop files, pick the right python version, make sure that you've got all executables, etc.
