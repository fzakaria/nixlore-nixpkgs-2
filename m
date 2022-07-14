From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: enable aarch64-darwin support for discord-canary
Date: Thu, 14 Jul 2022 10:11:41 +0000
Message-ID: <179379.rc920989484@nixpkgs.nixlore.dev>
In-Reply-To: <179379.patch.b86abe5cf424@nixpkgs.nixlore.dev>
References: <179379@nixpkgs.nixlore.dev> <179379.patch.b86abe5cf424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179379#discussion_r920989484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
> @@ -1,76 +1,86 @@
> [...]
> -    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    sourceProvenance = with sourceTypes; [binaryNativeCode];
>      license = licenses.unfree;
> -    maintainers = with maintainers; [ ldesgoui MP2E devins2518 ];
> -    platforms = [ "x86_64-linux" "x86_64-darwin" ]
> -      ++ lib.optionals (branch == "ptb") [ "aarch64-darwin" ];
> +    maintainers = with maintainers; [ldesgoui MP2E devins2518];
> +    platforms =

The line break here is unecessary
