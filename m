From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nixos-generate-config: add networkmanager to template
Date: Fri, 19 Nov 2021 20:54:11 +0000
Message-ID: <146642.rc753525813@nixpkgs.nixlore.dev>
In-Reply-To: <146642.rc753525623@nixpkgs.nixlore.dev>
References: <146642@nixpkgs.nixlore.dev> <146642.rc753525623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146642#discussion_r753525813
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -62,6 +65,12 @@ sub runCommand {
>      elsif ($arg eq "--show-hardware-config") {
>          $showHardwareConfig = 1;
>      }
> +    elsif ($arg eq "--dont-configure-user") {
> +        $dontConfigureUser = 1;
> +    }
> +    elsif ($arg eq "--uninteractive") {

thanks noninteractive is better
