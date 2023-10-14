From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sat, 14 Oct 2023 23:53:44 +0000
Message-ID: <260006.rc1359689422@nixpkgs.nixlore.dev>
In-Reply-To: <260006.rc1359229104@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.rc1359229104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1359689422
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -1,887 +1,675 @@
> [...]
> -
> -      pidfile = "/run/prosody/prosody.pid"
> -
> -      log = "*syslog"
> -
> -      data_path = "${cfg.dataDir}"
> -      plugin_paths = {
> -        ${lib.concatStringsSep ", " (map (n: "\"${n}\"") cfg.extraPluginPaths) }

Yes this makes sense with the other list being additive for virtualhost -- thanks for checking.
