From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytone-emu: init at unstable-2023-06-15
Date: Wed, 09 Aug 2023 09:35:11 +0000
Message-ID: <237890.rc1288218743@nixpkgs.nixlore.dev>
In-Reply-To: <237890.patch.33bf1c9273e1@nixpkgs.nixlore.dev>
References: <237890@nixpkgs.nixlore.dev> <237890.patch.33bf1c9273e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237890#discussion_r1288218743
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/anytone-emu/default.nix b/pkgs/applications/radio/anytone-emu/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    darwin.apple_sdk.frameworks.CoreFoundation
> +  ];
> +
> +  meta = with lib; {
> +    description = "A tiny emulator for AnyTone radios";
> +    homepage = "https://github.com/hmatuschek/anytone-emu";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ janik ];

```suggestion
    maintainers = with maintainers; [ janik ];
    platforms = platforms.linux;
```
