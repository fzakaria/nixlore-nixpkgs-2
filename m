From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/teleport: init + tests
Date: Tue, 11 Jan 2022 09:33:38 +0000
Message-ID: <153825.rc781954480@nixpkgs.nixlore.dev>
In-Reply-To: <153825.patch.0806c2602a21@nixpkgs.nixlore.dev>
References: <153825@nixpkgs.nixlore.dev> <153825.patch.0806c2602a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153825#discussion_r781954480
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
> @@ -0,0 +1,98 @@
> [...]
> +        example = literalExpression ''
> +          {
> +            teleport = {
> +              nodename = "client";
> +              advertise_ip = "192.168.1.2";
> +              auth_token = "60bdc117-8ff4-478d-95e4-9914597847eb";
> +              auth_servers = [ "192.168.1.1:3025" ];
> +              log.severity = "DEBUG";

this attrsets looks like it's not closed
```suggestion
              log.severity = "DEBUG";
            };
```
