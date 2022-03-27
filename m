From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] reicast: remove && flycast: init at 1.2
Date: Sun, 27 Mar 2022 14:14:57 +0000
Message-ID: <163209.rc835913973@nixpkgs.nixlore.dev>
In-Reply-To: <163209.patch.fd50b8692083@nixpkgs.nixlore.dev>
References: <163209@nixpkgs.nixlore.dev> <163209.patch.fd50b8692083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163209#discussion_r835913973
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/flycast/default.nix b/pkgs/applications/emulators/flycast/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    miniupnpc
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/flyinghead/flycast";
> +    changelog = "https://github.com/flyinghead/flycast/releases/tag/v${version}";
> +    description = "A multi-platform Sega Dreamcast, Naomi and Atomiswave emulator";
> +    mainProgram = "flycast";

```suggestion
```
that is the default
