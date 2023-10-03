From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Tue, 03 Oct 2023 07:58:28 +0000
Message-ID: <250792.rc1343665939@nixpkgs.nixlore.dev>
In-Reply-To: <250792.patch.f3ad4def37a2@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.patch.f3ad4def37a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1343665939
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rkvm.nix b/nixos/modules/services/misc/rkvm.nix
> @@ -0,0 +1,168 @@
> [...]
> +                '';
> +              };
> +
> +              certificate = mkOption {
> +                type = types.path;
> +                default = "/etc/rkvm/certificate.pem";
> +                description = mdDoc ''
> +                  TLS certificate path. This should be generated with the rkvm-certificate-gen CLI.

```suggestion
                  TLS certificate path.
                  
                  ::: {.note}
                  This should be generated with {command}`rkvm-certificate-gen`.
                  :::
```

I'm adding suggestions for notes on all the other ones as well, so that whoever looks through the option search site won't have to be lucky to click this one.
