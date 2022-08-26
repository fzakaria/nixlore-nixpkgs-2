From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Fri, 26 Aug 2022 13:14:41 +0000
Message-ID: <188002.rc956031049@nixpkgs.nixlore.dev>
In-Reply-To: <188002.rc955864904@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev> <188002.rc955864904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#discussion_r956031049
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -140,6 +140,50 @@ let
> [...]
> +          text/javascript
> +          text/plain
> +          text/vcard
> +          text/vnd.rim.location.xloc
> +          text/vtt
> +          text/x-component
> +          text/x-cross-domain-policy
> +          text/xml;

Gzip and brotli have different parameter names.
