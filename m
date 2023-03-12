From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fcitx: remove version 4
Date: Sun, 12 Mar 2023 23:56:05 +0000
Message-ID: <220776.rc1133345775@nixpkgs.nixlore.dev>
In-Reply-To: <220776.patch.051b74fe7d73@nixpkgs.nixlore.dev>
References: <220776@nixpkgs.nixlore.dev> <220776.patch.051b74fe7d73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220776#discussion_r1133345775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -292,3 +292,5 @@ In addition to numerous new and upgraded packages, this release has the followin
>  - The option `services.prometheus.exporters.pihole.interval` does not exist anymore and has been removed.
>  
>  - `k3s` can now be configured with an EnvironmentFile for its systemd service, allowing secrets to be provided without ending up in the Nix Store.
> +
> +- The `i18n.inputMethod.fcitx` option has been removed. Please use `i18n.inputMethod.fcitx5` instead. `pkgs.fcitx` has also been removed.

Please see the comment under the headline.

```suggestion
- The `i18n.inputMethod.fcitx` option has been replaced with `i18n.inputMethod.fcitx5` because fcitx 4 `pkgs.fcitx` has been removed.
```
