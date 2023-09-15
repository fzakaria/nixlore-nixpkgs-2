From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zephyr-sdk: init at 0.16.1
Date: Fri, 15 Sep 2023 15:51:26 +0000
Message-ID: <255017.rc1327494896@nixpkgs.nixlore.dev>
In-Reply-To: <255017@nixpkgs.nixlore.dev>
References: <255017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255017#discussion_r1327494896
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/zephyr-sdk/default.nix b/pkgs/development/embedded/zephyr-sdk/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +    cp -r . $out
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://www.zephyrproject.org/";

Maybe
```suggestion
    homepage = "https://github.com/zephyrproject-rtos/sdk-ng";
```
?
