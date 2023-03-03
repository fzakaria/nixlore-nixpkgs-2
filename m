From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] phosh: 0.23 -> 0.25.1
Date: Fri, 03 Mar 2023 13:44:12 +0000
Message-ID: <219355.rc1124473352@nixpkgs.nixlore.dev>
In-Reply-To: <219355.patch.2455dfab0da8@nixpkgs.nixlore.dev>
References: <219355@nixpkgs.nixlore.dev> <219355.patch.2455dfab0da8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219355#discussion_r1124473352
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/phosh.nix b/nixos/modules/services/x11/desktop-managers/phosh.nix
> @@ -173,7 +173,7 @@ in
>      systemd.services.phosh = {
>        wantedBy = [ "graphical.target" ];
>        serviceConfig = {
> -        ExecStart = "${cfg.package}/bin/phosh";
> +        ExecStart = "${cfg.package}/bin/phosh-session";

Binary renamed by upstream.
