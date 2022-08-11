From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firefox-syncserver: init
Date: Thu, 11 Aug 2022 19:45:11 +0000
Message-ID: <176835.rc943867505@nixpkgs.nixlore.dev>
In-Reply-To: <176835.patch.bd1978e91177@nixpkgs.nixlore.dev>
References: <176835@nixpkgs.nixlore.dev> <176835.patch.bd1978e91177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176835#discussion_r943867505
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firefox-syncserver.nix b/nixos/modules/services/networking/firefox-syncserver.nix
> @@ -0,0 +1,339 @@
> [...]
> +        NoNewPrivileges = true;
> +        PrivateDevices = true;
> +        ProtectClock = true;
> +        ProtectKernelLogs = true;
> +        ProtectControlGroups = true;
> +        ProtectKernelModules = true;
> +        SystemCallArchitectures = "native";
> +        MemoryDenyWriteExecute = false; # needed by python cffi

Not sure I grok the comment <> value relationship here.
