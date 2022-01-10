From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] systemd v250
Date: Mon, 10 Jan 2022 10:36:28 +0000
Message-ID: <150491.c1008739700@nixpkgs.nixlore.dev>
In-Reply-To: <150491@nixpkgs.nixlore.dev>
References: <150491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150491#issuecomment-1008739700
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > An error is displayed during system startup:
> > ```
> > [   31.884744] systemd[2461]: /nix/store/iqms6zimc01336b0s0m0a30hg3nc48pp-systemd-250.1/lib/systemd/system-generators/systemd-gpt-auto-generator failed with exit status 1.
> > ```
> 
> Reproduced locally, but it should not be executed in the first place, per #146497

This feels orthogonal. Mind opening a PR for that?
