From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lldap: init at 0.4.3; nixos/lldap: init; nixosTests.lldap: init
Date: Mon, 24 Apr 2023 07:10:25 +0000
Message-ID: <227916.c1519507758@nixpkgs.nixlore.dev>
In-Reply-To: <227916@nixpkgs.nixlore.dev>
References: <227916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227916#issuecomment-1519507758
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, https://github.com/NixOS/nixpkgs/blob/6577af679354e6df48fac646b46178455412abc1/pkgs/servers/kanidm/default.nix#L65-L70 doesn't build its frontend from source because of #89426 either :woman_shrugging: 

Regarding your nixos module:
I can give you write access to https://github.com/IndeedNotJames/nixpkgs, so you can push directly to this branch, if you wish.

There are a few things I would do different at first glance (e.g. `mkPackageOptionMD`) but nothing deal breaking :)
You can also reach me at https://matrix.to/#/@me:indeednotjames.com if you want to chat about it

I guess we could also build a simple VM test :thinking:
