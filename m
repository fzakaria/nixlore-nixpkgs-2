From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] capstone: 4.0.2 -> 5.0.1
Date: Mon, 07 Aug 2023 17:35:25 +0000
Message-ID: <245527.rc1286196470@nixpkgs.nixlore.dev>
In-Reply-To: <245527.patch.b861ecbcd59a@nixpkgs.nixlore.dev>
References: <245527@nixpkgs.nixlore.dev> <245527.patch.b861ecbcd59a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245527#discussion_r1286196470
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1692,6 +1692,9 @@ self: super: with self; {
>    capstone = callPackage ../development/python-modules/capstone {
>      inherit (pkgs) capstone;
>    };
> +  capstone_4 = callPackage ../development/python-modules/capstone/capstone4.nix {
> +    inherit (pkgs) capstone_4;
> +  };

```suggestion
  capstone_4 = callPackage ../development/python-modules/capstone/4.nix {
    inherit (pkgs) capstone_4;
  };
```
