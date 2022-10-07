From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Insync: mark broken
Date: Fri, 07 Oct 2022 17:55:06 +0000
Message-ID: <193488.rc990368766@nixpkgs.nixlore.dev>
In-Reply-To: <193488.patch.700bfd6d8bcc@nixpkgs.nixlore.dev>
References: <193488@nixpkgs.nixlore.dev> <193488.patch.700bfd6d8bcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193488#discussion_r990368766
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/insync/v3.nix b/pkgs/applications/networking/insync/v3.nix
> @@ -80,5 +80,6 @@ stdenv.mkDerivation rec {
>  
>       There is a 15-day free trial, and it is a paid application after that.
>      '';
> +    broken = true;

```suggestion
    # download URL removed
    broken = true;
```
