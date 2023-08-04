From: "Tom-Hubrecht" <Tom-Hubrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/netbird-server: init module
Date: Fri, 04 Aug 2023 18:35:07 +0000
Message-ID: <247118.rc1284731806@nixpkgs.nixlore.dev>
In-Reply-To: <247118.rc1284680203@nixpkgs.nixlore.dev>
References: <247118@nixpkgs.nixlore.dev> <247118.rc1284680203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247118#discussion_r1284731806
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird-server.nix b/nixos/modules/services/networking/netbird-server.nix
> @@ -0,0 +1,336 @@
> [...]
> +        ClientConfig = {
> +          Issuer = NETBIRD_AUTH_AUTHORITY;
> +          TokenEndpoint = NETBIRD_AUTH_TOKEN_ENDPOINT;
> +          ClientID = NETBIRD_IDP_MGMT_CLIENT_ID;
> +          ClientSecret = NETBIRD_IDP_MGMT_CLIENT_SECRET;
> +          GrantType = "client_credentials";
> +        };
> +        ExtraConfig = cfg.idpManagerExtraConfig;

Are you talking of the grant_type ?
