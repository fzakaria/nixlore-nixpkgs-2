From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add headscale module
Date: Thu, 27 Jan 2022 22:06:27 +0000
Message-ID: <157046.rc794036850@nixpkgs.nixlore.dev>
In-Reply-To: <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
References: <157046@nixpkgs.nixlore.dev> <157046.patch.00db4205fbb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157046#discussion_r794036850
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -0,0 +1,486 @@
> [...]
> +          };
> +          httpListen = mkOption {
> +            type = types.nullOr types.str;
> +            default = ":http";
> +            description = ''
> +              When HTTP-01 challenge is chosen, letsencrypt must set up a
> +              verification endpoint, and it will be listning on:
> +              :http = port 80

```suggestion
              verification endpoint, and it will be listening on:
              :http = port 80
```
this will render the final line as normal text, if you want to make clear that this line is part of a config you should wrap it in the appropriate docbook tags (eg `<literal>`)
