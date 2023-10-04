From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/locate: rename option `locate` -> `package`
Date: Wed, 04 Oct 2023 21:16:03 +0000
Message-ID: <259009.rc1346476906@nixpkgs.nixlore.dev>
In-Reply-To: <259009.r1658504350@nixpkgs.nixlore.dev>
References: <259009@nixpkgs.nixlore.dev> <259009.r1658504350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259009#discussion_r1346476906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -261,6 +261,8 @@
>  
>  - Setting `nixpkgs.config` options while providing an external `pkgs` instance will now raise an error instead of silently ignoring the options. NixOS modules no longer set `nixpkgs.config` to accomodate this. This specifically affects `services.locate`, `services.xserver.displayManager.lightdm.greeters.tiny` and `programs.firefox` NixOS modules. No manual intervention should be required in most cases, however, configurations relying on those modules affecting packages outside the system environment should switch to explicit overlays.
>  
> +- The `services.locate.locate` has been renamed to `services.locate.package` to align with the convention of other services.
> +

I don't think we need this. There are no breaking changes and the warning with the renaming should be enough.
