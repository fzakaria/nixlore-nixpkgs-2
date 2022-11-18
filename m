From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ida-free: init at 8.1.0.221006
Date: Fri, 18 Nov 2022 00:31:47 +0000
Message-ID: <201544.rc1025874374@nixpkgs.nixlore.dev>
In-Reply-To: <201544.patch.b19a2842ceed@nixpkgs.nixlore.dev>
References: <201544@nixpkgs.nixlore.dev> <201544.patch.b19a2842ceed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201544#discussion_r1025874374
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ida-free/default.nix b/pkgs/applications/misc/ida-free/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +  meta = {
> +    description = "Freeware version of the world's smartest and most feature-full disassembler";
> +    homepage = "https://hex-rays.com/ida-free/";
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ athre0z ];
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = [ "x86_64-linux" ];
    mainProgram = "ida";
```
