From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kavita: init
Date: Mon, 01 May 2023 23:20:28 +0000
Message-ID: <228002.rc1181961461@nixpkgs.nixlore.dev>
In-Reply-To: <228002.rc1181915289@nixpkgs.nixlore.dev>
References: <228002@nixpkgs.nixlore.dev> <228002.rc1181915289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228002#discussion_r1181961461
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kavita.nix b/nixos/modules/services/web-apps/kavita.nix
> @@ -0,0 +1,85 @@
> [...]
> +
> +    users = {
> +      users.${cfg.user} = {
> +        description = "kavita service user";
> +        isSystemUser = true;
> +        group = cfg.user;
> +        home = cfg.dataDir;
> +        createHome = true;

I see. I wonder if there's there a recommended way to create these (persistent) data directories?
