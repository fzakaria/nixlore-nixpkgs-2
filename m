From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discord-development: init at {0.0.216,0.0.8778}
Date: Mon, 17 Apr 2023 15:43:47 +0000
Message-ID: <226632.rc1168927448@nixpkgs.nixlore.dev>
In-Reply-To: <226632.patch.985e990c456b@nixpkgs.nixlore.dev>
References: <226632@nixpkgs.nixlore.dev> <226632.patch.985e990c456b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226632#discussion_r1168927448
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -49,7 +59,7 @@ let
>      downloadPage = "https://discordapp.com/download";
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      license = licenses.unfree;
> -    maintainers = with maintainers; [ MP2E artturin infinidoge ];
> +    maintainers = with maintainers; [ MP2E artturin infinidoge jopejoe1 ];

This should be separated into its own commit
