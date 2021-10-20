From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: make pipewire optional
Date: Wed, 20 Oct 2021 11:05:27 +0000
Message-ID: <142332.rc732659045@nixpkgs.nixlore.dev>
In-Reply-To: <142332.patch.10a54d382b92@nixpkgs.nixlore.dev>
References: <142332@nixpkgs.nixlore.dev> <142332.patch.10a54d382b92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142332#discussion_r732659045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/slack/default.nix b/pkgs/applications/networking/instant-messengers/slack/default.nix
> @@ -33,10 +33,11 @@
> [...]
>  , nss
>  , pango
> -, pipewire
>  , systemd
>  , xdg-utils
>  , xorg
> +, enablePipewire ? false
> +, pipewire ? null

```suggestion
, pipewire
```

``? null`` is not required and actual harmful because it hides errors.
