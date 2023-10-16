From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Mon, 16 Oct 2023 13:08:50 +0000
Message-ID: <257733.rc1360642705@nixpkgs.nixlore.dev>
In-Reply-To: <257733.patch.bb52194e8eba@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.patch.bb52194e8eba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1360642705
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tachidesk-server/package.nix b/pkgs/by-name/ta/tachidesk-server/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +      Tachidesk is an independent Tachiyomi compatible software and is not a Fork of Tachiyomi.
> +
> +      Tachidesk-Server is as multi-platform as you can get. Any platform that runs java and/or has a modern browser can run it. This includes Windows, Linux, macOS, chrome OS, etc.
> +    '';
> +    homepage = "https://github.com/Suwayomi/Tachidesk-Server";
> +    license = licenses.mpl20;
> +    platforms = jdk17_headless.meta.platforms;
> +    maintainers = with maintainers; [ ratcornu ];

Just adding a few more attributes

```suggestion
    description = "A free and open source manga reader server that runs extensions built for Tachiyomi.";
    longDescription = ''
      A free and open source manga reader server that runs extensions built for Tachiyomi.

      Tachidesk is an independent Tachiyomi compatible software and is not a Fork of Tachiyomi.

      Tachidesk-Server is as multi-platform as you can get. Any platform that runs java and/or has a modern browser can run it. This includes Windows, Linux, macOS, chrome OS, etc.
    '';
    homepage = "https://github.com/Suwayomi/Tachidesk-Server";
    downloadPage = "https://github.com/Suwayomi/Tachidesk-Server/releases";
    changelog = "https://github.com/Suwayomi/Tachidesk-Server/releases/tag/v${finalAttrs.version}";
    license = licenses.mpl20;
    platforms = jdk17_headless.meta.platforms;
    maintainers = with maintainers; [ ratcornu ];
    mainProgram = "tachidesk-server";
```
