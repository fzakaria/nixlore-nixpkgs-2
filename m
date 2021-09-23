From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btop: init at 1.0.5
Date: Thu, 23 Sep 2021 00:07:42 +0000
Message-ID: <139018.rc714392374@nixpkgs.nixlore.dev>
In-Reply-To: <139018.patch.9f08c2d4b9e0@nixpkgs.nixlore.dev>
References: <139018@nixpkgs.nixlore.dev> <139018.patch.9f08c2d4b9e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139018#discussion_r714392374
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/btop/default.nix b/pkgs/tools/system/btop/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    runHook preInstall
> +    make install PREFIX=$out
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A monitor of resources";
> +    homepage = "https://htop.dev";

```suggestion
    homepage = "https://github.com/aristocratos/btop";
```
