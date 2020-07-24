From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/croc: init
Date: Fri, 24 Jul 2020 09:46:14 +0000
Message-ID: <93629.rc459955551@nixpkgs.nixlore.dev>
In-Reply-To: <93629.rc459053088@nixpkgs.nixlore.dev>
References: <93629@nixpkgs.nixlore.dev> <93629.rc459053088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93629#discussion_r459955551
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/croc.nix b/nixos/modules/services/networking/croc.nix
> @@ -0,0 +1,78 @@
> [...]
> +        DynamicUser = true;
> +        LockPersonality = true;
> +        MemoryDenyWriteExecute = true;
> +        NoNewPrivileges = true;
> +        PrivateDevices = true;
> +        PrivateMounts = true;
> +        PrivateNetwork = false;
> +        PrivateTmp = true;

That's a pretty solid argument. Thanks for sharing that, I'll try the same next time I attempt to harden a service.
