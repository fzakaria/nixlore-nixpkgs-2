From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Draft: nixos/jellyfin: use upstream jellyfin unit
Date: Wed, 08 Dec 2021 21:50:52 +0000
Message-ID: <149715.rc765273100@nixpkgs.nixlore.dev>
In-Reply-To: <149715.patch.96aa376ac409@nixpkgs.nixlore.dev>
References: <149715@nixpkgs.nixlore.dev> <149715.patch.96aa376ac409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149715#discussion_r765273100
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -44,6 +44,9 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +
> +    systemd.packages = [ cfg.package ]; # will this get merged at systemd level?

I'm not sure I understand the question
