From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] discord: add option to install Vencord
Date: Mon, 08 May 2023 05:42:27 +0000
Message-ID: <229173.rc1187043711@nixpkgs.nixlore.dev>
In-Reply-To: <229173.patch.2562f4dd6155@nixpkgs.nixlore.dev>
References: <229173@nixpkgs.nixlore.dev> <229173.patch.2562f4dd6155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229173#discussion_r1187043711
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -59,7 +59,7 @@ let
>      downloadPage = "https://discordapp.com/download";
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      license = licenses.unfree;
> -    maintainers = with maintainers; [ MP2E artturin infinidoge jopejoe1 ];
> +    maintainers = with maintainers; [ MP2E Scrumplex artturin infinidoge jopejoe1 ];

Nit: This should technically be in its own commit
