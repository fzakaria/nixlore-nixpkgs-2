From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mastodon: seperate localDomain from hosting and add webDomain cfg
Date: Fri, 11 Nov 2022 11:21:05 +0000
Message-ID: <200682.rc1020129864@nixpkgs.nixlore.dev>
In-Reply-To: <200682.patch.bdcf58a50277@nixpkgs.nixlore.dev>
References: <200682@nixpkgs.nixlore.dev> <200682.patch.bdcf58a50277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200682#discussion_r1020129864
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -637,7 +644,7 @@ in {
>      services.nginx = lib.mkIf cfg.configureNginx {
>        enable = true;
>        recommendedProxySettings = true; # required for redirections to work
> -      virtualHosts."${cfg.localDomain}" = {

Some form of migration is required for existing users. What and how?
