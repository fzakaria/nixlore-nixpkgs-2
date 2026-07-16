From: "Alper-Celik" <Alper-Celik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add support for caddy webserver
Date: Thu, 16 Jul 2026 12:37:19 +0000
Message-ID: <164565.c4991892546@nixpkgs.nixlore.dev>
In-Reply-To: <164565@nixpkgs.nixlore.dev>
References: <164565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164565#issuecomment-4991892546
X-GitHub-Login: Alper-Celik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for pointers @onny , tho your config deviates from upstream config in some place like some security options and such.

tbf config isnt that hard and if mainainers have changed their mind i would like to contribute and maintain a caddy config for the nextcloud module. even if maintainers still dont want it i think i might extract and do a more comperhensive nextcloud caddy nixos module that follows upstream nginx config more closely.

also it is kinda intresting how nextcloud-aio project uses caddy in front of httpd instead.

also i wonder would using franken php be possible or prefferable tho i am really inexperienced on php side of things.

also i will convert my collabara online config to caddy too i think so i might try creating a pr for it too. 

my current state of it : https://github.com/Alper-Celik/MyServers/blob/rpi5-caddy/rpi5/nextcloud.nix#L81

refeences i used:
- @onny 's config https://github.com/onny/nixos-nextcloud-testumgebung/blob/c3fdbf165814d403a8f8e81ff8e15adcbe7eadd0/nextcloud-extras.nix#L131
- upstream nginx config https://docs.nextcloud.com/server/33/admin_manual/installation/nginx.html#nextcloud-in-the-webroot-of-nginx
