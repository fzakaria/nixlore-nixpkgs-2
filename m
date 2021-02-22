From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Mon, 22 Feb 2021 18:59:08 +0000
Message-ID: <113244.rc580510628@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc580397297@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc580397297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r580510628
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/sourcehut.xml b/nixos/modules/services/misc/sourcehut/sourcehut.xml
> @@ -0,0 +1,114 @@
> [...]
> +    <link linkend="opt-networking.firewall.allowedTCPPorts">firewall.allowedTCPPorts</link> = [ 22 80 443 ];
> +  };
> +
> +  services.sourcehut = {
> +    <link linkend="opt-services.sourcehut.enable">enable</link> = true;
> +    <link linkend="opt-services.sourcehut.hostName">hostName</link> = "${fqdn}";
> +    <link linkend="opt-services.sourcehut.services">services</link> = [ "meta" "man" "git" ];
> +    <link linkend="opt-services.sourcehut.settings">settings</link> = {

unable to reproduce (`nix-build release.nix -A manual.x86_64-linux` builds as expected). My drv path is different `/nix/store/9n7h3hxsfhdkcrcwwlljp4yjmp51zv72-nixos-manual-html.drv`. Pushing my latest revision...
