From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redmine: 4.2.10 -> 5.0.5
Date: Thu, 18 May 2023 12:07:19 +0000
Message-ID: <232607.rc1197738174@nixpkgs.nixlore.dev>
In-Reply-To: <232607.patch.eb222f0f9710@nixpkgs.nixlore.dev>
References: <232607@nixpkgs.nixlore.dev> <232607.patch.eb222f0f9710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232607#discussion_r1197738174
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
> @@ -419,7 +419,7 @@ in
>          Group = cfg.group;
>          TimeoutSec = "300";
>          WorkingDirectory = "${cfg.package}/share/redmine";
> -        ExecStart="${bundle} exec rails server webrick -e production -p ${toString cfg.port} -P '${cfg.stateDir}/redmine.pid'";
> +        ExecStart="${bundle} exec rails server -u webrick -e production -p ${toString cfg.port} -P '${cfg.stateDir}/redmine.pid'";

`rails` command has changed.
