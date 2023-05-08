From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: `tls.loader` add acme support, add secrets option
Date: Mon, 08 May 2023 10:23:30 +0000
Message-ID: <230120.rc1187282011@nixpkgs.nixlore.dev>
In-Reply-To: <230120.patch.d1e34ecb452d@nixpkgs.nixlore.dev>
References: <230120@nixpkgs.nixlore.dev> <230120.patch.d1e34ecb452d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230120#discussion_r1187282011
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -216,13 +216,19 @@ in {
>  
>        tls = {
>          loader = mkOption {
> -          type = with types; nullOr (enum [ "file" "off" ]);
> +          type = with types; nullOr (enum [ "file" "off" "acme" ]);

Just for my OCD ;D

```suggestion
          type = with types; nullOr (enum [  "off" "file" "acme" ]);
```
