From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] update nextcloud.nix to change log type
Date: Fri, 22 Oct 2021 17:43:12 +0000
Message-ID: <141018.rc734733505@nixpkgs.nixlore.dev>
In-Reply-To: <141018.patch.e5e21d765251@nixpkgs.nixlore.dev>
References: <141018@nixpkgs.nixlore.dev> <141018.patch.e5e21d765251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141018#discussion_r734733505
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -84,6 +84,11 @@ in {
>        default = 2;
>        description = "Log level value between 0 (DEBUG) and 4 (FATAL).";
>      };
> +    logType = mkOption {
> +      type = types.str;
> +      default = "syslog";
> +      description = "log driver used, could be errorlog, file, syslog or systemd";

First character of a sentence is upper, also please terminate the sentence with a `.`.
