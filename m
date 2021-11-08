From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add webdav package and webdav service
Date: Mon, 08 Nov 2021 13:09:38 +0000
Message-ID: <145035.rc744708039@nixpkgs.nixlore.dev>
In-Reply-To: <145035.rc744563540@nixpkgs.nixlore.dev>
References: <145035@nixpkgs.nixlore.dev> <145035.rc744563540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145035#discussion_r744708039
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/webdav.nix b/nixos/modules/services/network-filesystems/webdav.nix
> @@ -0,0 +1,91 @@
> [...]
> +        type = types.anything;
> +        default = { };
> +        description = "Attrset that is converted and passed as config file.";
> +        example = literalExpression ''
> +          {
> +              address = "0.0.0.0";
> +              port = 8080;
> +              scope = "/srv/webdav";

> I don't mind change the example value to /var/lib/webdav, but I don't think /var/lib/webdav is a good default option.

What is a good default then? 

Samba does https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/network-filesystems/samba.nix#L187-L194
