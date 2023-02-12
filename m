From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphin-emu: remove stable, 5.0-17995 -> 5.0-18498
Date: Sun, 12 Feb 2023 17:50:38 +0000
Message-ID: <216019.rc1103847389@nixpkgs.nixlore.dev>
In-Reply-To: <216019.patch.4535a5aa3565@nixpkgs.nixlore.dev>
References: <216019@nixpkgs.nixlore.dev> <216019.patch.4535a5aa3565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216019#discussion_r1103847389
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dolphin-emu/default.nix b/pkgs/applications/emulators/dolphin-emu/default.nix
> @@ -1,126 +1,191 @@
> [...]
> -    wxGTK30
> -    soundtouch
> -    miniupnpc
> +    libXdmcp
>      mbedtls_2
> -    curl
> -    lzo
> +    mgba

Prevents evaluation on Darwin where `mgba` is unsupported (but should probably be marked broken?).
