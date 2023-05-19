From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/river: init module
Date: Fri, 19 May 2023 14:55:10 +0000
Message-ID: <232011.rc1199060395@nixpkgs.nixlore.dev>
In-Reply-To: <232011.patch.8f421acbc591@nixpkgs.nixlore.dev>
References: <232011@nixpkgs.nixlore.dev> <232011.patch.8f421acbc591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232011#discussion_r1199060395
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/wayland-session.nix b/nixos/modules/programs/wayland/wayland-session.nix
> @@ -0,0 +1,26 @@
> +{ lib, ... }: with lib; {

```suggestion
{ lib, pkgs, ... }: with lib; {
```
