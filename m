From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Sat, 08 Jan 2022 17:23:26 +0000
Message-ID: <153896.rc780688096@nixpkgs.nixlore.dev>
In-Reply-To: <153896.patch.d2b979b35497@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev> <153896.patch.d2b979b35497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#discussion_r780688096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1302,6 +1304,10 @@ in {
>  
>    bottleneck = callPackage ../development/python-modules/bottleneck { };
>  
> +  boxx = callPackage ../development/python-modules/boxx { };
> +
> +  bpycv = callPackage ../development/python-modules/bpycv/default.nix {};

```suggestion
  bpycv = callPackage ../development/python-modules/bpycv {};
```
