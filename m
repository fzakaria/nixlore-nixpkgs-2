From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/invoiceplane allow caddy to run on specified port
Date: Tue, 08 Aug 2023 21:01:09 +0000
Message-ID: <246056.rc1287685462@nixpkgs.nixlore.dev>
In-Reply-To: <246056.patch.4aa59a9f158b@nixpkgs.nixlore.dev>
References: <246056@nixpkgs.nixlore.dev> <246056.patch.4aa59a9f158b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246056#discussion_r1287685462
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/invoiceplane.nix b/nixos/modules/services/web-apps/invoiceplane.nix
> @@ -79,6 +79,12 @@ let
>              adjusted as required.
>            '';
>          };
> +        port = mkOption {
> +          type = types.int;

```suggestion
          type = types.port;
```
