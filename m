From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waydroid: Init module Waydroid
Date: Tue, 19 Oct 2021 23:24:44 +0000
Message-ID: <141076.c947180896@nixpkgs.nixlore.dev>
In-Reply-To: <141076@nixpkgs.nixlore.dev>
References: <141076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141076#issuecomment-947180896
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Nice! I don't know much about systemd, but I'd think you want to tighten the unit up a little bit with some sandboxing/security features? There should be examples in other modules, I think.
> 
> Never got around to changing my kernel to the _right_ kernel for testing waydroid out.

systemd can make use of cgroups to limit resource usage or it can be configured to run a service as a different user. I'm not sure if waydroid can be run as a user other than root, specifically setting-up waydroid0 and loading kernel modules when necessary.
