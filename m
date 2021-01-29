From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boundary: init at 0.1.4
Date: Fri, 29 Jan 2021 17:04:16 +0000
Message-ID: <111151.rc566964503@nixpkgs.nixlore.dev>
In-Reply-To: <111151.rc566954489@nixpkgs.nixlore.dev>
References: <111151@nixpkgs.nixlore.dev> <111151.rc566954489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111151#discussion_r566964503
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/boundary/default.nix b/pkgs/tools/networking/boundary/default.nix
> @@ -0,0 +1,49 @@
> +{ stdenv, lib, fetchurl, unzip }:
> +let

What do you mean by "resolve this let in"?
This is how plenty of pre-built packages fetch dependencies.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/firecracker/default.nix#L3-L27
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/vscode/vscodium.nix#L3-L28
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/p3x-onenote/default.nix#L3-L31
https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/broadcom-sta/default.nix#L3-L13

If there's a better way I'm all ears
