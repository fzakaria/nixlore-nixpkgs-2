From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Having Blender stable and LTS versions
Date: Tue, 26 Sep 2023 02:26:34 +0000
Message-ID: <256845.c1734730792@nixpkgs.nixlore.dev>
In-Reply-To: <256845@nixpkgs.nixlore.dev>
References: <256845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256845#issuecomment-1734730792
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You probably need to `--override-input nixpkgs nixpkgs/<version>` for version to match your system.
>
> For my nixos config? I'm using almost all nixos-23.05 packages now, with the exception of `oversteer` and `git-credential-oauth`. The command didn't do anything for `nix flake update`

I assume, for your `nix run` invocation. If you use flake from your config, you'd need to ensure that its nixpkgs follows config's.
