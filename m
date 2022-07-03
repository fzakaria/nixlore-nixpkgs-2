From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gf: init at unstable-2022-06-22
Date: Sun, 03 Jul 2022 02:02:39 +0000
Message-ID: <179500.rc912419402@nixpkgs.nixlore.dev>
In-Reply-To: <179500.patch.08af75839643@nixpkgs.nixlore.dev>
References: <179500@nixpkgs.nixlore.dev> <179500.patch.08af75839643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179500#discussion_r912419402
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16660,6 +16660,10 @@ with pkgs;
>      readline = readline81;
>    };
>  
> +  gf = callPackage ../development/tools/misc/gf {
> +    freetypeSupport = true;
> +  };
> +

```suggestion
  gf = callPackage ../development/tools/misc/gf { };

```
