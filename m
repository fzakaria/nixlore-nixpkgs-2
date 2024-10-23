From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfortigui: init at 0.9.8-1
Date: Wed, 23 Oct 2024 07:12:50 +0000
Message-ID: <214308.rc1812026683@nixpkgs.nixlore.dev>
In-Reply-To: <214308.patch.aa8bfd15064d@nixpkgs.nixlore.dev>
References: <214308@nixpkgs.nixlore.dev> <214308.patch.aa8bfd15064d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214308#discussion_r1812026683
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10302,6 +10302,8 @@ with pkgs;
>  
>    openfpgaloader = callPackage ../development/embedded/fpga/openfpgaloader { };
>  
> +  openfortigui = callPackage ../applications/networking/openfortigui { };

```suggestion
  openfortigui = libsForQt5.callPackage ../applications/networking/openfortigui { };
```
