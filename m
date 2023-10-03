From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Tue, 03 Oct 2023 08:21:26 +0000
Message-ID: <250792.rc1343700370@nixpkgs.nixlore.dev>
In-Reply-To: <250792.patch.f3ad4def37a2@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.patch.f3ad4def37a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1343700370
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rkvm.nix b/nixos/modules/services/misc/rkvm.nix
> @@ -0,0 +1,168 @@
> [...]
> +        default = {
> +          certificate = "/etc/rkvm/certificate.pem";
> +        };
> +        example = literalExpression ''{
> +          certificate = "/etc/rkvm/certificate.pem";
> +          server = "server.local:5258"
> +        }'';
> +        description = mdDoc "Structured client dameon configuration";

```suggestion
        description = mdDoc "Structured client daemon configuration";
```
