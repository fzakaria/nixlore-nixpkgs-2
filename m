From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Zammad
Date: Wed, 02 Feb 2022 12:00:02 +0000
Message-ID: <157693.rc797534329@nixpkgs.nixlore.dev>
In-Reply-To: <157693.rc796983142@nixpkgs.nixlore.dev>
References: <157693@nixpkgs.nixlore.dev> <157693.rc796983142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157693#discussion_r797534329
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/zammad.nix b/nixos/modules/services/development/zammad.nix
> @@ -0,0 +1,217 @@
> [...]
> +      home = cfg.dataDir;
> +      group = "zammad";
> +    };
> +
> +    users.groups.zammad = {};
> +
> +    services.postgresql = {
> +      enable = true;

Okay. I'm trying to rewrite the database bit using https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/mail/sympa.nix as a model
