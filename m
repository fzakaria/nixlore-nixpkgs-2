From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-alertmanager: init at 0.5.0
Date: Tue, 07 Dec 2021 08:49:27 +0000
Message-ID: <136693.rc763765295@nixpkgs.nixlore.dev>
In-Reply-To: <136693.rc748447849@nixpkgs.nixlore.dev>
References: <136693@nixpkgs.nixlore.dev> <136693.rc748447849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136693#discussion_r763765295
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/matrix-alertmanager/update.nix b/pkgs/servers/monitoring/matrix-alertmanager/update.nix
> @@ -0,0 +1,35 @@
> +{ lib, writeShellScript
> +, coreutils, jq, common-updater-scripts
> +, curl, wget, gnugrep, yarn, prefetch-yarn-deps
> +}:
> +
> +writeShellScript "update-matrix-alertmanager" ''

Because shell scripts are outdate, and not working with nix flakes that well. It would break for me, as I don't have a NIX_PATH
