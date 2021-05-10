From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: harden ProcSubset and ProtectProc
Date: Mon, 10 May 2021 14:54:36 +0000
Message-ID: <122452.rc629430391@nixpkgs.nixlore.dev>
In-Reply-To: <122452.rc629383762@nixpkgs.nixlore.dev>
References: <122452@nixpkgs.nixlore.dev> <122452.rc629383762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122452#discussion_r629430391
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
> @@ -1007,13 +1007,15 @@ in
> [...]
>          ProtectClock = true;
>          ProtectControlGroups = true;
>          ProtectHome = true;
>          ProtectHostname = true;
>          ProtectKernelLogs = true;
>          ProtectKernelModules = true;
>          ProtectKernelTunables = true;
> +        ProtectProc = "noaccess";

Sorry, I had not seen your link because I'had only read the email and github does not send edits.
