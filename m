From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: use `types.port` and `mkEnableOption` in nixos modules
Date: Thu, 10 Nov 2022 04:36:43 +0000
Message-ID: <200440.rc1018644344@nixpkgs.nixlore.dev>
In-Reply-To: <200440.patch.b4674b39c192@nixpkgs.nixlore.dev>
References: <200440@nixpkgs.nixlore.dev> <200440.patch.b4674b39c192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200440#discussion_r1018644344
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/brillo.nix b/nixos/modules/hardware/brillo.nix
> @@ -8,13 +8,12 @@ in
>    options = {
>      hardware.brillo = {
>        enable = mkEnableOption (lib.mdDoc ''
> -        Enable brillo in userspace.
> +        brillo in userspace.
>          This will allow brightness control from users in the video group.

```suggestion
        This will allow brightness control from users in the video group
```
