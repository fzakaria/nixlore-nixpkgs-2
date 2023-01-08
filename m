From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudlog: init at 2.3
Date: Sun, 08 Jan 2023 22:59:43 +0000
Message-ID: <208712.rc1064216422@nixpkgs.nixlore.dev>
In-Reply-To: <208712.patch.c281dd3e05b0@nixpkgs.nixlore.dev>
References: <208712@nixpkgs.nixlore.dev> <208712.patch.c281dd3e05b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208712#discussion_r1064216422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/cloudlog.nix b/nixos/modules/services/web-apps/cloudlog.nix
> @@ -0,0 +1,395 @@
> [...]
> +      ln -s ${cfg.dataDir}/uploads $out/uploads
> +      ln -s ${cfg.dataDir}/backup $out/backup
> +      ln -s ${cfg.dataDir}/logbook $out/logbook
> +
> +      rm -f $out/assets/json/{dok,sota,wwff}.txt
> +      ln -s ${cfg.dataDir}/assets/json/dok.txt $out/assets/json/dok.txt
> +      ln -s ${cfg.dataDir}/assets/json/sota.txt $out/assets/json/sota.txt
> +      ln -s ${cfg.dataDir}/assets/json/wwff.txt $out/assets/json/wwff.txt

Is there a better way to do this?
