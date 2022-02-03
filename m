From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gocyclo: 2015-02-08 -> 0.4.0
Date: Thu, 03 Feb 2022 14:48:23 +0000
Message-ID: <157227.rc798639278@nixpkgs.nixlore.dev>
In-Reply-To: <157227.patch.de2b4f1aec70@nixpkgs.nixlore.dev>
References: <157227@nixpkgs.nixlore.dev> <157227.patch.de2b4f1aec70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157227#discussion_r798639278
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gocyclo/default.nix b/pkgs/development/tools/gocyclo/default.nix
> @@ -1,26 +1,23 @@
> [...]
> -
> -buildGoPackage rec {
> -  pname = "gocyclo-unstable";
> -  version = "2015-02-08";
> -  rev = "aa8f8b160214d8dfccfe3e17e578dd0fcc6fede7";
> -
> -  goPackagePath = "github.com/alecthomas/gocyclo";
> +buildGoModule rec {

Nit :-)

```suggestion

buildGoModule rec {
```
