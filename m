From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xinit: don't unset DBUS_SESSION_BUS_ADDRESS in startx
Date: Thu, 22 Apr 2021 06:07:52 +0000
Message-ID: <120064.rc618104955@nixpkgs.nixlore.dev>
In-Reply-To: <120064.patch.fc0a5b577e0f@nixpkgs.nixlore.dev>
References: <120064@nixpkgs.nixlore.dev> <120064.patch.fc0a5b577e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120064#discussion_r618104955
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -773,6 +773,12 @@ self: super:
>        "--with-launchdaemons-dir=\${out}/LaunchDaemons"
>        "--with-launchagents-dir=\${out}/LaunchAgents"
>      ];
> +    patches = [
> +      (fetchpatch {
> +        url = https://git.archlinux.org/svntogit/packages.git/plain/trunk/fs46369.patch?h=packages/xorg-xinit;

```suggestion
        url = "https://git.archlinux.org/svntogit/packages.git/plain/repos/extra-x86_64/fs46369.patch?h=packages/xorg-xinit&id=40f3ac0a31336d871c76065270d3f10e922d06f3";
```
