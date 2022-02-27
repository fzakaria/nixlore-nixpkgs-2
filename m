From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcstat: 2017-05-28 -> 0.0.1
Date: Sun, 27 Feb 2022 20:10:18 +0000
Message-ID: <161341.rc815485950@nixpkgs.nixlore.dev>
In-Reply-To: <161341.patch.60779b767755@nixpkgs.nixlore.dev>
References: <161341@nixpkgs.nixlore.dev> <161341.patch.60779b767755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161341#discussion_r815485950
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/pcstat/default.nix b/pkgs/tools/system/pcstat/default.nix
> @@ -1,19 +1,17 @@
> [...]
>  
> -buildGoPackage {
> +buildGoModule {
>    pname = "pcstat-unstable";
> -  version = "2017-05-28";
> -
> -  goPackagePath = "github.com/tobert/pcstat";
> +  version = "2021-09-20";

Why not use the `0.0.1` version and tag upstream made at that date?
