From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Having Blender stable and LTS versions
Date: Mon, 25 Sep 2023 22:56:26 +0000
Message-ID: <256845.c1734574111@nixpkgs.nixlore.dev>
In-Reply-To: <256845@nixpkgs.nixlore.dev>
References: <256845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256845#issuecomment-1734574111
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You probably need to `--override-input nixpkgs nixpkgs/<version>` for version to match your system.

For my nixos config? I'm using almost all nixos-23.05 packages now, with the exception of `oversteer` and `git-credential-oauth`. The command didn't do anything for `nix flake update`

This sounds like a separate issue though. Should I open a different issue for this problem?

(EDIT - I forgot to mention, this is exclusively a wayland problem. I forgot i've added `libdecor` to the steam package to enable wayland support for steam's blender. Running `WAYLAND_DISPLAY="" nvidia-offload blender` works.)
