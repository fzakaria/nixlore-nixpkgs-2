From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] colima: 0.4.2 -> 0.4.4
Date: Mon, 04 Jul 2022 11:12:56 +0000
Message-ID: <179522.rc912897877@nixpkgs.nixlore.dev>
In-Reply-To: <179522.patch.bcf4d832b25b@nixpkgs.nixlore.dev>
References: <179522@nixpkgs.nixlore.dev> <179522.patch.bcf4d832b25b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179522#discussion_r912897877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/colima/default.nix b/pkgs/applications/virtualization/colima/default.nix
> @@ -1,54 +1,63 @@
> [...]
>        rm -rf $out/.git
>      '';
>    };
>  
>    nativeBuildInputs = [ installShellFiles makeWrapper ];
>  
> -  vendorSha256 = "sha256-91Ex3RPWxOHyZcR3Bo+bRdDAFw2mEGiC/uNKjdX2kuw=";
> +  vendorSha256 = "jDzDwK7qA9lKP8CfkKzfooPDrHuHI4OpiLXmX9vOpOg=";

```suggestion
  vendorSha256 = "sha256-jDzDwK7qA9lKP8CfkKzfooPDrHuHI4OpiLXmX9vOpOg=";
```
