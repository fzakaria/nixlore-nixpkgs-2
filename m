From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixFlakes: enable flakes
Date: Fri, 21 May 2021 17:08:49 +0000
Message-ID: <120141.c846110098@nixpkgs.nixlore.dev>
In-Reply-To: <120141@nixpkgs.nixlore.dev>
References: <120141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120141#issuecomment-846110098
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it very bad UX? You add a line to a configuration file or set a flag on the command line. This seems pretty similar to how you enable experimental features in rustc, for instance.

The bad UX that I mean is really in that there are a perceived 10.000 different ways of enabling this at 10.000 different points.

- Config
- Environment variables
- Command flag overrides
- ...

in

- CI
- Nix
- Nixos
- Devshell
- VM
- ...

One has to do that every time, and it often times is nothing more than a cause for frustration.

So at least the `nixFlakes` patches are dear to me, since they solve exactly this.
