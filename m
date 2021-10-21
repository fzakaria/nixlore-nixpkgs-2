From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] driftctl: init at 0.15.0
Date: Thu, 21 Oct 2021 17:49:23 +0000
Message-ID: <138494.rc733917144@nixpkgs.nixlore.dev>
In-Reply-To: <138494.patch.3f2049618a91@nixpkgs.nixlore.dev>
References: <138494@nixpkgs.nixlore.dev> <138494.patch.3f2049618a91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138494#discussion_r733917144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/driftctl/default.nix b/pkgs/applications/networking/cluster/driftctl/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +                  /pkg/alerter             \
> +                  /pkg/remote              \
> +                  /pkg/middlewares         \
> +                  /pkg/cmd/scan/output     \
> +                  /pkg/iac/terraform/state \
> +                  /pkg/iac/supplier ; do
> +      mkdir -p ./source/$prefix/github.com/cloudskiff
> +      ln -sf $PWD/source ./source/$prefix/github.com/cloudskiff/driftctl

```suggestion
      ln -sf source source/$prefix/github.com/cloudskiff/driftctl
```
