From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_rippled-validator-keys-tool:_20180927-d7774bc_?= =?utf-8?q?=E2=86=92_0.3.2?=
Date: Sun, 14 Feb 2021 17:54:07 +0000
Message-ID: <113127.rc575842166@nixpkgs.nixlore.dev>
In-Reply-To: <113127.rc575841186@nixpkgs.nixlore.dev>
References: <113127@nixpkgs.nixlore.dev> <113127.rc575841186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113127#discussion_r575842166
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rippled/validator-keys-tool.nix b/pkgs/servers/rippled/validator-keys-tool.nix
> @@ -1,27 +1,29 @@
> [...]
>  
>    installPhase = ''
> +    runHook preInstall
>      install -D validator-keys $out/bin/validator-keys
> +    runHook postInstall
>    '';
>  
>    meta = with lib; {

I suppose I must (though I have no idea what this package does and have no desire to learn about cryptocurrencies)...
