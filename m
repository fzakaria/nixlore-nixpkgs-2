From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nslcd: pull in network-online.target
Date: Tue, 02 Jun 2020 11:13:33 +0000
Message-ID: <89323.rc433798333@nixpkgs.nixlore.dev>
In-Reply-To: <89323.rc433791109@nixpkgs.nixlore.dev>
References: <89323@nixpkgs.nixlore.dev> <89323.rc433791109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89323#discussion_r433798333
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
> @@ -257,6 +257,8 @@ in
>      systemd.services = mkIf cfg.daemon.enable {
>        nslcd = {
>          wantedBy = [ "multi-user.target" ];
> +        wants = [ "network-online.target" ];

Confused it with nscd.
