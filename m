From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Sat, 21 Aug 2021 10:53:18 +0000
Message-ID: <133537.rc693339527@nixpkgs.nixlore.dev>
In-Reply-To: <133537.patch.075d11213142@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.patch.075d11213142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r693339527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/foomatic-db-ppds/default.nix b/pkgs/misc/cups/drivers/foomatic-db-ppds/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +}:
> +
> +
> +let
> +
> +  foomatic-db-packages = [ foomatic-db foomatic-db-nonfree ];
> +
> +  foomatic-db-combined = buildEnv {

```suggestion
}:

let
  foomatic-db-packages = [ foomatic-db foomatic-db-nonfree ];

  foomatic-db-combined = buildEnv {
```
