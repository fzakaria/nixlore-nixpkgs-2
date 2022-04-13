From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1-systemd: Add LVM2 support (+ test)
Date: Wed, 13 Apr 2022 20:11:19 +0000
Message-ID: <168302.rc849857499@nixpkgs.nixlore.dev>
In-Reply-To: <168302.patch.2633e82e1a1c@nixpkgs.nixlore.dev>
References: <168302@nixpkgs.nixlore.dev> <168302.patch.2633e82e1a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168302#discussion_r849857499
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/lvm.nix b/nixos/modules/tasks/lvm.nix
> @@ -31,8 +35,14 @@ in {
>        environment.systemPackages = [ cfg.package ];
>        systemd.packages = [ cfg.package ];
>  
> -      # TODO: update once https://github.com/NixOS/nixpkgs/pull/93006 was merged
> +      # XXX update once https://github.com/NixOS/nixpkgs/pull/93006 was merged

The linked PR is closed, maybe the comment should be removed or adjusted?
