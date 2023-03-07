From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-kms-plugin: init at 0.7.0
Date: Tue, 07 Mar 2023 02:18:42 +0000
Message-ID: <219900.rc1127271149@nixpkgs.nixlore.dev>
In-Reply-To: <219900.patch.a259a28151bc@nixpkgs.nixlore.dev>
References: <219900@nixpkgs.nixlore.dev> <219900.patch.a259a28151bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219900#discussion_r1127271149
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-kms-plugin/default.nix b/pkgs/tools/security/step-kms-plugin/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  ldflags = [
> +    "-w"
> +    "-s"
> +    "-X github.com/smallstep/step-kms-plugin/cmd.Version=${version}"
> +  ];
> +
> +  vendorHash = "sha256-Z1hMZGRLiLlrYlyV4GBL+zCPJv+i/EcZPI07RinpY2Q=";

```suggestion
  vendorHash = "sha256-U9MKRW4rUdh6FTAr9lrKplBFzKM7mLll9zvRypobkl0=";
```
