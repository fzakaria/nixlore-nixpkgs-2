From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] losslesscut-bin: 3.46.2 -> 3.48.2, refactor expression, and add aarch64-darwin support
Date: Sun, 04 Dec 2022 19:10:03 +0000
Message-ID: <154838.rc1039016706@nixpkgs.nixlore.dev>
In-Reply-To: <154838.patch.bd2a5f009a87@nixpkgs.nixlore.dev>
References: <154838@nixpkgs.nixlore.dev> <154838.patch.bd2a5f009a87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154838#discussion_r1039016706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/losslesscut-bin/build-from-windows.nix b/pkgs/applications/video/losslesscut-bin/build-from-windows.nix
> @@ -0,0 +1,45 @@
> +{ lib
> +, stdenvNoCC
> +, fetchurl
> +, p7zip
> +, useMklink ? false
> +, customSymlinkCommand ? null

Is that unused?
