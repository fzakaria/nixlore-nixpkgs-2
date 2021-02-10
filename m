From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nebula: add basic module
Date: Wed, 10 Feb 2021 01:46:11 +0000
Message-ID: <111518.rc573382175@nixpkgs.nixlore.dev>
In-Reply-To: <111518.patch.064e0af80b57@nixpkgs.nixlore.dev>
References: <111518@nixpkgs.nixlore.dev> <111518.patch.064e0af80b57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111518#discussion_r573382175
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
> @@ -0,0 +1,187 @@
> [...]
> +        };
> +      };
> +
> +      # Open the chosen port for UDP.
> +      networking.firewall.allowedUDPPorts = [ cfg.listen.port ];
> +
> +      # Create the service user and its group.
> +      users.users."nebula" = {

```suggestion
      users.users.nebula = {
```

Quotes aren't required here.
