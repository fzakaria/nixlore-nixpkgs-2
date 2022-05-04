From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protonvpn-cli: 2.2.6 -> 3.11.1, protonvpn-cli_2: init at 2.2.11
Date: Wed, 04 May 2022 21:53:14 +0000
Message-ID: <170726.rc865416341@nixpkgs.nixlore.dev>
In-Reply-To: <170726.patch.ac247e0885f8@nixpkgs.nixlore.dev>
References: <170726@nixpkgs.nixlore.dev> <170726.patch.ac247e0885f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170726#discussion_r865416341
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29022,6 +29022,7 @@ with pkgs;
>    protonmail-bridge = callPackage ../applications/networking/protonmail-bridge { };
>  
>    protonvpn-cli = callPackage ../applications/networking/protonvpn-cli { };
> +  protonvpn-cli2 = callPackage ../applications/networking/protonvpn-cli/2.nix { };

```suggestion
  protonvpn-cli_2 = callPackage ../applications/networking/protonvpn-cli/2.nix { };
```
