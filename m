From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: init at 1.0.2
Date: Tue, 01 Feb 2022 23:14:33 +0000
Message-ID: <153228.rc797133226@nixpkgs.nixlore.dev>
In-Reply-To: <153228.patch.600a14b34a9c@nixpkgs.nixlore.dev>
References: <153228@nixpkgs.nixlore.dev> <153228.patch.600a14b34a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153228#discussion_r797133226
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/double-commander/default.nix b/pkgs/applications/misc/double-commander/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +    # # DSX plugins
> +    # lazbuild plugins/dsx/DSXLocate/src/DSXLocate.lpi
> +  '';
> +
> +  installPhase = ''
> +    install -Dt $out/bin doublecmd
> +

```suggestion
    install -Dm644 install/linux/doublecmd.desktop -t $out/share/applications
    install -Dm644 doublecmd.png -t $out/share/pixmaps
    install -Dm644 install/linux/*.1 -t $out/share/man/man1
```
