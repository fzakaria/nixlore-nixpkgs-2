From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/autoUpgrade: add flake support
Date: Wed, 08 Jul 2020 21:17:55 +0000
Message-ID: <89416.rc451830890@nixpkgs.nixlore.dev>
In-Reply-To: <89416.patch.c9daa81eff92@nixpkgs.nixlore.dev>
References: <89416@nixpkgs.nixlore.dev> <89416.patch.c9daa81eff92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89416#discussion_r451830890
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -35,10 +45,20 @@ let cfg = config.system.autoUpgrade; in
> [...]
> +          "extra-binary-caches"
> +          "http://my-cache.example.org/"
> +        ];
>          description = ''
>            Any additional flags passed to <command>nixos-rebuild</command>.
> +
> +          If you are using flakes and use a local repo you can add
> +          <command>[ --update-input" "nixpkgs" "--commit-lock-file" ]</command>

```suggestion
          <command>[ "--update-input" "nixpkgs" "--commit-lock-file" ]</command>
```
