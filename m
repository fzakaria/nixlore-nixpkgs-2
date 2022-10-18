From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-daemon: make checkConfig fully disable nix.conf validation
Date: Tue, 18 Oct 2022 19:38:09 +0000
Message-ID: <161124.rc998635289@nixpkgs.nixlore.dev>
In-Reply-To: <161124.patch.bf6d84958df3@nixpkgs.nixlore.dev>
References: <161124@nixpkgs.nixlore.dev> <161124.patch.bf6d84958df3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161124#discussion_r998635289
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -383,8 +383,15 @@ in
>          type = types.bool;
>          default = true;
>          description = lib.mdDoc ''
> -          If enabled (the default), checks for data type mismatches and that Nix
> -          can parse the generated nix.conf.
> +          If enabled (the default), checks that Nix can parse the generated nix.conf.

```suggestion
          If enabled, checks that Nix can parse the generated nix.conf.
```

That is already in the search ui.
