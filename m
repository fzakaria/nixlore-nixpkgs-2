From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 20 Jul 2022 15:36:42 +0000
Message-ID: <162484.rc925759940@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc892828575@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc892828575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r925759940
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +        ip-from-header = true;
> +        listeners = [{
> +          host = "*4";
> +          port = 81;
> +        }];
> +      };
> +      # root is required to function in nixos .
> +      # port 81 is set to default to allow nginx to reverse proxy into keter,

I set the default to 6981
