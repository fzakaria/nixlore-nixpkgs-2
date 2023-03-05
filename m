From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] katawa-shoujo: init at 1.3.1
Date: Sun, 05 Mar 2023 17:05:40 +0000
Message-ID: <214941.rc1125701273@nixpkgs.nixlore.dev>
In-Reply-To: <214941.patch.992b72241df5@nixpkgs.nixlore.dev>
References: <214941@nixpkgs.nixlore.dev> <214941.patch.992b72241df5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214941#discussion_r1125701273
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katawa-shoujo/default.nix b/pkgs/games/katawa-shoujo/default.nix
> @@ -0,0 +1,179 @@
> [...]
> +    # https://ks.renai.us/viewtopic.php?f=13&p=248149#p248149
> +    license = with licenses; [ cc-by-nc-nd-30 ];
> +    maintainers = with maintainers; [ OPNA2608 ];
> +    # Building Ren'Py6 from source would allow more, but too much of a hassle
> +    platforms = platforms.x86;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    # Needs different srcDetails & installPhase
> +    broken = stdenv.hostPlatform.isWindows;

```suggestion
```
Windows is such a low tier platform that it is kinda expected to be broken if not explicitly mentioned but not that important
