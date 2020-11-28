From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: init 0.96.0
Date: Sat, 28 Nov 2020 18:42:02 +0000
Message-ID: <98234.rc532092857@nixpkgs.nixlore.dev>
In-Reply-To: <98234.rc532086679@nixpkgs.nixlore.dev>
References: <98234@nixpkgs.nixlore.dev> <98234.rc532086679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98234#discussion_r532092857
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
> @@ -0,0 +1,433 @@
> [...]
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.n8n = {
> +      description = "N8N service";
> +      after = [ "target.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      serviceConfig = {

[This](https://gist.github.com/ageis/f5595e59b1cddb1513d1b425a323db04) is a nice read, if you're interested.
