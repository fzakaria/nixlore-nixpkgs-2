From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] smb3-foundry: init at 1.2
Date: Mon, 17 Jul 2023 20:54:29 +0000
Message-ID: <244023.rc1265893532@nixpkgs.nixlore.dev>
In-Reply-To: <244023.patch.9538a7b3681c@nixpkgs.nixlore.dev>
References: <244023@nixpkgs.nixlore.dev> <244023.patch.9538a7b3681c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244023#discussion_r1265893532
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/smb3-foundry/default.nix b/pkgs/applications/misc/smb3-foundry/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/mchlnix/SMB3-Foundry";
> +    description = "A modern Super Mario Bros. 3 Level Editor";
> +    changelog = "https://github.com/mchlnix/SMB3-Foundry/releases/tag/${version}";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ tomasajt ];

```suggestion
    license = lib.licenses.gpl3Only;
    platforms = lib.platforms.unix;
    maintainers = with lib.maintainers; [ tomasajt ];
```
