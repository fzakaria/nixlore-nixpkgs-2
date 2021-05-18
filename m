From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: convert netatalk to settings-style configuration
Date: Tue, 18 May 2021 13:01:54 +0000
Message-ID: <123164.rc634354917@nixpkgs.nixlore.dev>
In-Reply-To: <123164.rc633984726@nixpkgs.nixlore.dev>
References: <123164@nixpkgs.nixlore.dev> <123164.rc633984726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123164#discussion_r634354917
X-GitHub-Login: ghost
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

Doesn't seem to be significant, my netatalk server is running fine with a re-ordered config.
