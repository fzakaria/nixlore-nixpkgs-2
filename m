From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphin-emu-primehack: init at 1.0.5
Date: Wed, 17 Nov 2021 02:33:39 +0000
Message-ID: <145199.rc750836353@nixpkgs.nixlore.dev>
In-Reply-To: <145199.patch.76799f3bc5bb@nixpkgs.nixlore.dev>
References: <145199@nixpkgs.nixlore.dev> <145199.patch.76799f3bc5bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145199#discussion_r750836353
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dolphin-emu/primehack.nix b/pkgs/misc/emulators/dolphin-emu/primehack.nix
> @@ -0,0 +1,161 @@
> [...]
> +, miniupnpc
> +, enet
> +, mbedtls
> +, soundtouch
> +, sfml
> +, fmt
> +, vulkan-loader ? null
> +, libpulseaudio ? null

```suggestion
, vulkan-loader
, libpulseaudio
```

those packages are under normal condition not null.
