From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd-lock-handler: init at 2.4.1
Date: Thu, 20 Jul 2023 07:22:05 +0000
Message-ID: <228063.rc1269038687@nixpkgs.nixlore.dev>
In-Reply-To: <228063.patch.df43ae51197c@nixpkgs.nixlore.dev>
References: <228063@nixpkgs.nixlore.dev> <228063.patch.df43ae51197c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228063#discussion_r1269038687
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd-lock-handler/default.nix b/pkgs/os-specific/linux/systemd-lock-handler/default.nix
> @@ -0,0 +1,25 @@
> +{ lib
> +, buildGoModule
> +, fetchFromSourcehut
> +}:
> +
> +buildGoModule rec {
> +  pname = "systemd-lock-handler";
> +  version = "2.4.1";

Version 2.4.2 has been released.
