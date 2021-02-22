From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Mon, 22 Feb 2021 19:08:53 +0000
Message-ID: <113244.rc580517175@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc580397297@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc580397297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r580517175
X-GitHub-Login: tgunnoe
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

Ok thanks, It's likely something on my side.
