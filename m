From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: allow setuid/setgid syscalls
Date: Thu, 11 Mar 2021 19:20:21 +0000
Message-ID: <103910.rc592654050@nixpkgs.nixlore.dev>
In-Reply-To: <103910.rc541962776@nixpkgs.nixlore.dev>
References: <103910@nixpkgs.nixlore.dev> <103910.rc541962776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103910#discussion_r592654050
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -542,7 +542,7 @@ in
>          PrivateMounts = true;
>          # System Call Filtering
>          SystemCallArchitectures = "native";
> -        SystemCallFilter = "~@clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @raw-io @reboot @resources @setuid @swap";
> +        SystemCallFilter = "~@clock @cpu-emulation @debug @keyring @memlock @module @mount @obsolete @raw-io @reboot @resources @swap";

Missed the comment, sorry. Unfortunately not able to handle this right now - I'll likely be stuck in construction noise for the next couple of weeks...
