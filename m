From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: add virtualHosts.<name>.listenAddresses option
Date: Fri, 20 Aug 2021 14:27:44 +0000
Message-ID: <134008.rc692991102@nixpkgs.nixlore.dev>
In-Reply-To: <134008.patch.98e354074fdd@nixpkgs.nixlore.dev>
References: <134008@nixpkgs.nixlore.dev> <134008.patch.98e354074fdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134008#discussion_r692991102
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/vhost-options.nix b/nixos/modules/services/web-servers/apache-httpd/vhost-options.nix
> @@ -47,10 +47,27 @@ in
> [...]
> +
> +    listenAddresses = mkOption {
> +      type = with types; nonEmptyListOf str;
> +
> +      description = ''
> +        Listen addresses for this virtual host.
> +        Compared to <literal>listen</literal> this only sets the addreses
> +        and the ports are choosen automatically.

```suggestion
        and the ports are chosen automatically.
```
