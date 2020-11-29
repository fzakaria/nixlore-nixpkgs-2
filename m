From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: init 0.96.0
Date: Sun, 29 Nov 2020 15:05:04 +0000
Message-ID: <98234.rc532222060@nixpkgs.nixlore.dev>
In-Reply-To: <98234.rc532086679@nixpkgs.nixlore.dev>
References: <98234@nixpkgs.nixlore.dev> <98234.rc532086679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98234#discussion_r532222060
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

**Full** bonus points awarded :sparkles:
