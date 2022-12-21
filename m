From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Wed, 21 Dec 2022 22:19:24 +0000
Message-ID: <207115.rc1054885557@nixpkgs.nixlore.dev>
In-Reply-To: <207115.r1226811774@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.r1226811774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1054885557
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ipa.nix b/nixos/modules/config/ipa.nix
> @@ -0,0 +1,241 @@
> [...]
> +          Use `nix-prefetch-url http://$server/ipa/config/ca.crt` to
> +          obtain the file and the hash.
> +        '';
> +      };
> +
> +      domain = mkOption {
> +        type = types.str;
> +        example = "in.corp.com";

```suggestion
        example = "in.corp";
```

lets use an internal tld
