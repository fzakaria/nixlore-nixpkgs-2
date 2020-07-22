From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/croc: init
Date: Wed, 22 Jul 2020 20:08:42 +0000
Message-ID: <93629.rc459053088@nixpkgs.nixlore.dev>
In-Reply-To: <93629.patch.be6463cd9d7b@nixpkgs.nixlore.dev>
References: <93629@nixpkgs.nixlore.dev> <93629.patch.be6463cd9d7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93629#discussion_r459053088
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

Not that it hurts but I'm pretty sure at least one or two of these options are redundant given `DynamicUser` (and maybe others). Since I'm not providing you specifics feel free to either do a quick search and see or disregard this comment :smile:
