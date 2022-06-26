From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/thunar: init
Date: Sun, 26 Jun 2022 16:19:51 +0000
Message-ID: <179108.rc906841725@nixpkgs.nixlore.dev>
In-Reply-To: <179108.rc906831062@nixpkgs.nixlore.dev>
References: <179108@nixpkgs.nixlore.dev> <179108.rc906831062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179108#discussion_r906841725
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/thunar.nix b/nixos/modules/programs/thunar.nix
> @@ -0,0 +1,44 @@
> [...]
> +    in {
> +      environment.systemPackages = [
> +        package
> +      ];
> +
> +      services.dbus.packages = [
> +        package
> +        pkgs.xfce.xfconf

I may add a module for `xfconf` in another PR.
