From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hollywood: init at 1.22
Date: Wed, 22 Jun 2022 03:49:51 +0000
Message-ID: <178252.rc903256223@nixpkgs.nixlore.dev>
In-Reply-To: <178252.patch.2d66c91a51b6@nixpkgs.nixlore.dev>
References: <178252@nixpkgs.nixlore.dev> <178252.patch.2d66c91a51b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178252#discussion_r903256223
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27011,6 +27011,10 @@ with pkgs;
>      gtk = gtk3;
>    };
>  
> +  hollywood = callPackage ../applications/misc/hollywood {
> +    pygments = python3Packages.pygments;

```suggestion
    inherit (python3.pkgs) pygments;
```
