From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: add recommended brotli settings
Date: Fri, 26 Aug 2022 20:35:26 +0000
Message-ID: <188002.rc956430683@nixpkgs.nixlore.dev>
In-Reply-To: <188002.rc955864904@nixpkgs.nixlore.dev>
References: <188002@nixpkgs.nixlore.dev> <188002.rc955864904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188002#discussion_r956430683
X-GitHub-Login: SuperSandro2000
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

I mean that we can move the mime types into a nix variable and re-use them for both compressions.
