From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Fri, 13 Oct 2023 10:29:54 +0000
Message-ID: <260006.rc1358085050@nixpkgs.nixlore.dev>
In-Reply-To: <260006.patch.e6de61b2fbc3@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.patch.e6de61b2fbc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1358085050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -1,885 +1,659 @@
> [...]
> -      };
> -    };
> +      ::: {.note}
> +      Prosody passes the contents of the `ssl` option from the config file almost directly to LuaSec, the
> +      library used for SSL/TLS support in Prosody. LuaSec accepts a range of options here, mostly things
> +      that it passes directly to OpenSSL. It is recommended to leave Prosody's defaults in most cases, unless
> +      you know what you are doing (you could easily reduce security or introduce unnecessary compatibility
> +      issues with clients and other servers).

```suggestion
      you know what you are doing.
      You could easily reduce security or introduce unnecessary compatibility issues with clients and other servers!
```
