From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softether: 4.29 -> 4.38
Date: Sat, 29 Jan 2022 23:59:53 +0000
Message-ID: <157102.rc795106136@nixpkgs.nixlore.dev>
In-Reply-To: <157102.patch.cbb34c531c64@nixpkgs.nixlore.dev>
References: <157102@nixpkgs.nixlore.dev> <157102.patch.cbb34c531c64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157102#discussion_r795106136
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21641,7 +21641,8 @@ with pkgs;
>    openfire = callPackage ../servers/xmpp/openfire { };
>  
>    softether_4_29 = callPackage ../servers/softether/4.29.nix { };
> -  softether = softether_4_29;
> +  softether_4_38 = callPackage ../servers/softether/4.38.nix { };
> +  softether = softether_4_38;

```suggestion
  softether = callPackage ../servers/softether/default.nix { };
```
