From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add goeland module
Date: Tue, 22 Nov 2022 21:10:35 +0000
Message-ID: <199755.rc1029822416@nixpkgs.nixlore.dev>
In-Reply-To: <199755.rc1028430031@nixpkgs.nixlore.dev>
References: <199755@nixpkgs.nixlore.dev> <199755.rc1028430031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199755#discussion_r1029822416
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/goeland.nix b/nixos/modules/services/mail/goeland.nix
> @@ -0,0 +1,58 @@
> [...]
> +      example = "Mon, 00:00:00";
> +      description = mdDoc "How often to run goeland, in systemd time format";
> +    };
> +  };
> +
> +  config =
> +    let
> +      goelandDirectory = "/var/lib/goeland";

No worries, I added the option 👍🏽
