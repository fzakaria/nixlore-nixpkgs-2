From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Having Blender stable and LTS versions
Date: Tue, 26 Sep 2023 02:43:07 +0000
Message-ID: <256845.c1734742346@nixpkgs.nixlore.dev>
In-Reply-To: <256845@nixpkgs.nixlore.dev>
References: <256845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256845#issuecomment-1734742346
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > You probably need to `--override-input nixpkgs nixpkgs/<version>` for version to match your system.
> >
> >
> > For my nixos config? I'm using almost all nixos-23.05 packages now, with the exception of `oversteer` and `git-credential-oauth`. The command didn't do anything for `nix flake update`
>
> I assume, for your `nix run` invocation. If you use flake from your config, you'd need to ensure that its nixpkgs follows config's.

Oh oops. I got it running now. It also has the same issue with `nvidia-offload` though.
