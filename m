From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xcodes: build from source
Date: Sat, 30 Dec 2023 14:46:15 +0000
Message-ID: <245205.r1799563741@nixpkgs.nixlore.dev>
In-Reply-To: <245205@nixpkgs.nixlore.dev>
References: <245205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245205#pullrequestreview-1799563741
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Like @stephank, I get a build error:

```
$ nix build --nix-path nixpkgs=/Users/philip/.cache/nixpkgs-review/pr-245205/nixpkgs nixpkgs-overlays=/var/folders/2b/x9fgc9_s5bg24d7wm_5txz180000gn/T/tmpoefsy9ab --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation -f /Users/philip/.cache/nixpkgs-review/pr-245205/build.nix
error: hash mismatch in fixed-output derivation '/nix/store/hxb2rv5rcfydw515hpyvmjmcr73j1pfw-PromiseKit-1c296a8.drv':
         specified: sha256-iJvejh0bsYEZlixllcbNWjYti8Rh1lSJGF1xZr39ZgU=
            got:    sha256-zRxA++Pz/d79i023duA5047wsCqxUaExaevJqhxpk24=
error: 1 dependencies of derivation '/nix/store/5207dcpbwck245hr8rgnf4iqllm7zv16-xcodes-1.4.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vq0yj72z1xw7hl265h1w5wkzf2kpxlag-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/245205

1 package failed to build:
xcodes
```

I like this PR, though.
