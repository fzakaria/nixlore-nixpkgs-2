From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xp-pen-deco-01-v2-driver: init at 3.2.3.220323-1
Date: Sat, 23 Jul 2022 10:39:45 +0000
Message-ID: <182218.rc928108283@nixpkgs.nixlore.dev>
In-Reply-To: <182218@nixpkgs.nixlore.dev>
References: <182218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182218#discussion_r928108283
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pentablet-drivers/xp-pen-deco-01-v2-driver/default.nix b/pkgs/os-specific/linux/pentablet-drivers/xp-pen-deco-01-v2-driver/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://www.xp-pen.com/product/461.html";
> +    description = "Drivers for the XP-PEN Deco 01 v2 drawing tablet";
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    maintainers = with maintainers; [ virchau13 ];
> +    mainProgram = "xp-pen-deco-01-v2-driver";

Since this is the same as `pname` which is the default, it isn't required.
```suggestion
```
