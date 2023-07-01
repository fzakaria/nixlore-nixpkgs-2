From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] doc: dedocbookify nixpkgs manual
Date: Sat, 01 Jul 2023 14:21:04 +0000
Message-ID: <239636.rc1248859616@nixpkgs.nixlore.dev>
In-Reply-To: <239636.patch.be4d19ff1a9a@nixpkgs.nixlore.dev>
References: <239636@nixpkgs.nixlore.dev> <239636.patch.be4d19ff1a9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239636#discussion_r1248859616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixdoc/default.nix b/pkgs/tools/nix/nixdoc/default.nix
> @@ -2,38 +2,24 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "nixdoc";
> -  version = "1.0.1";
> +  version = "2.2.0-git+61f63fab";

```suggestion
  version = "unstable-2023-07-01";
```
