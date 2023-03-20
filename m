From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxManualConfig: install GDB scripts
Date: Mon, 20 Mar 2023 16:23:34 +0000
Message-ID: <221707.rc1142387889@nixpkgs.nixlore.dev>
In-Reply-To: <221707.patch.d57568fcad7e@nixpkgs.nixlore.dev>
References: <221707@nixpkgs.nixlore.dev> <221707.patch.d57568fcad7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221707#discussion_r1142387889
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -185,12 +198,14 @@ let
>        '';
>  
>        buildFlags = [
> +        "DTC_FLAGS=-@"

Can you add a comment on what this does and what `-@` means?
