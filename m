From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Sat, 29 Jan 2022 16:45:17 +0000
Message-ID: <157046.rc795073434@nixpkgs.nixlore.dev>
In-Reply-To: <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev> <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#discussion_r795073434
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -0,0 +1,472 @@
> [...]
> +        baseDomain = mkOption {
> +          type = types.str;
> +          default = "";
> +          description = ''
> +            Defines the base domain to create the hostnames for MagicDNS.
> +            <option>baseDomain</option> must be a FQDNs, without the trailing dot.
> +            The FQDN of the hosts will be
> +            <literal>hostname.namespace.base_domain</literal> (e.g., _myhost.mynamespace.example.com_).

the given example still uses markdown syntax.
```suggestion
            <literal>hostname.namespace.base_domain</literal> (e.g. 
            <literal>myhost.mynamespace.example.com</literal>).
```
