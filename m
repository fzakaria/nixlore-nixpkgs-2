From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: update docs
Date: Fri, 24 Jun 2022 14:15:39 +0000
Message-ID: <178858.rc906109459@nixpkgs.nixlore.dev>
In-Reply-To: <178858.patch.899a37d1909b@nixpkgs.nixlore.dev>
References: <178858@nixpkgs.nixlore.dev> <178858.patch.899a37d1909b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178858#discussion_r906109459
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.xml b/nixos/modules/services/matrix/synapse.xml
> @@ -33,18 +33,28 @@
> [...]
> +  '';
>  in {
>    networking = {
>      <link linkend="opt-networking.hostName">hostName</link> = "myhostname";
>      <link linkend="opt-networking.domain">domain</link> = "example.org";
>    };
> -  <link linkend="opt-networking.firewall.allowedTCPPorts">networking.firewall.allowedTCPPorts</link> = [ 80 443 ];
> +  <link linkend="opt-networking.firewall.allowedTCPPorts">networking.firewall.allowedTCPPorts</link> = [ 80 443 8448 ];

Isn't it pretty common to use 443 and a reverse proxy? I think we should propose that in the docs.
