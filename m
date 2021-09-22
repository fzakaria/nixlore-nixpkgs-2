From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gl-gsync-demo: init at 2020-12-27
Date: Wed, 22 Sep 2021 20:39:06 +0000
Message-ID: <107730.rc714293309@nixpkgs.nixlore.dev>
In-Reply-To: <107730.patch.2f49e7148b21@nixpkgs.nixlore.dev>
References: <107730@nixpkgs.nixlore.dev> <107730.patch.2f49e7148b21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107730#discussion_r714293309
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gl-gsync-demo/default.nix b/pkgs/games/gl-gsync-demo/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    install -D gl-gsync-demo -t $out/bin/
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    license = with licenses; mit;
> +    platforms = with platforms; linux;

```suggestion
    platforms = platforms.linux;
```
