From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Allow to build and run VMs on Darwin
Date: Thu, 25 Aug 2022 13:10:25 +0000
Message-ID: <180222.c1227238507@nixpkgs.nixlore.dev>
In-Reply-To: <180222@nixpkgs.nixlore.dev>
References: <180222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180222#issuecomment-1227238507
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@prusnak 
> What's the easiest/minimalistic way how to test this?

You can find my attempts at using this in https://github.com/NixOS/nixpkgs/issues/108984#issuecomment-1150149700 - it uses my temporary branch from which I extracted this PR. Note that it's a bit older than current version of this PR, and it requires you to use your own Linux builder or use the exact flake and my Cachix substituter.

@infinisil 
> Looking good! I can merge after conflict is resolved.

Only nixpkgs-fmt patch conflicted with master. I've rebased on top of the latest master now.
