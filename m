From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] advanced-rest-client: init at 17.0.9
Date: Tue, 11 Jun 2024 22:02:34 +0000
Message-ID: <247651.rc1635526811@nixpkgs.nixlore.dev>
In-Reply-To: <247651.patch.7dfc6224fabe@nixpkgs.nixlore.dev>
References: <247651@nixpkgs.nixlore.dev> <247651.patch.7dfc6224fabe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247651#discussion_r1635526811
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/advanced-rest-client/package.nix b/pkgs/by-name/ad/advanced-rest-client/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +    url = "https://github.com/advanced-rest-client/arc-electron/releases/download/v${version}/arc-linux-${version}-x86_64.AppImage";
> +    hash = "sha256-BGHrhv+tfuczlkpSfBuF4GFURU9lVjHXvvXqWxEVd9U=";
> +  };
> +
> +  extraInstallCommands = ''
> +    mkdir -p $out/share
> +    cp -rt $out/share ${desktopItem}/share/applications
> +    mv $out/bin/${pname}-${version} $out/bin/${pname}

```suggestion
```

No longer needed as of nixos 24.05
