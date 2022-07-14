From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: enable aarch64-darwin support for discord-canary
Date: Thu, 14 Jul 2022 10:11:53 +0000
Message-ID: <179379.rc920989679@nixpkgs.nixlore.dev>
In-Reply-To: <179379.patch.b86abe5cf424@nixpkgs.nixlore.dev>
References: <179379@nixpkgs.nixlore.dev> <179379.patch.b86abe5cf424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179379#discussion_r920989679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -1,76 +1,86 @@
> [...]
>    src = srcs.${stdenv.hostPlatform.system}.${branch};
>  
>    meta = with lib; {
>      description = "All-in-one cross-platform voice and text chat for gamers";
>      homepage = "https://discordapp.com/";
>      downloadPage = "https://discordapp.com/download";
> -    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    sourceProvenance = with sourceTypes; [binaryNativeCode];

The space there is wanted.
