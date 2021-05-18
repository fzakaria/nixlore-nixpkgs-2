From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: convert netatalk to settings-style configuration
Date: Tue, 18 May 2021 02:22:02 +0000
Message-ID: <123164.rc633984726@nixpkgs.nixlore.dev>
In-Reply-To: <123164.patch.5900fdccc707@nixpkgs.nixlore.dev>
References: <123164@nixpkgs.nixlore.dev> <123164.patch.5900fdccc707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123164#discussion_r633984726
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/netatalk.nix b/nixos/modules/services/network-filesystems/netatalk.nix
> @@ -3,43 +3,10 @@
> [...]
> -         (attrNames vol)
> -    ));
> -
> -  afpConf = ''[Global]
> -    extmap file = ${extmapFile}
> -    afp port = ${toString cfg.port}
> -
> -    ${cfg.extraConfig}

I didn't see any mention of order of entries being important in the man page. Can you please confirm that is correct?
