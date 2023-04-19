From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/fail2ban: update bantime options
Date: Wed, 19 Apr 2023 13:41:25 +0000
Message-ID: <226693.rc1171363690@nixpkgs.nixlore.dev>
In-Reply-To: <226693.rc1171031885@nixpkgs.nixlore.dev>
References: <226693@nixpkgs.nixlore.dev> <226693.rc1171031885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226693#discussion_r1171363690
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -254,7 +254,25 @@ in
> [...]
> +    (mkRenamedOptionModule [ "services" "fail2ban" "bantime-increment" "rndtime" ] [ "services" "fail2ban" "bantime" "rndtime" ])
> +    (mkRenamedOptionModule [ "services" "fail2ban" "bantime-increment" "maxtime" ] [ "services" "fail2ban" "bantime" "maxtime" ])
> +    (mkRenamedOptionModule [ "services" "fail2ban" "bantime-increment" "factor" ] [ "services" "fail2ban" "bantime" "factor" ])
> +    (mkRenamedOptionModule [ "services" "fail2ban" "bantime-increment" "formula" ] [ "services" "fail2ban" "bantime" "formula" ])
> +    (mkRenamedOptionModule [ "services" "fail2ban" "bantime-increment" "multipliers" ] [ "services" "fail2ban" "bantime" "multipliers" ])
> +    (mkRenamedOptionModule [ "services" "fail2ban" "bantime-increment" "overalljails" ] [ "services" "fail2ban" "bantime" "overalljails" ])
> +  ];
> +

I would be happy to explain more if that is what the eye emoji means but truly I have no idea what you meant with this emoji. Please clarify.
