From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linja-sike: init at 5.0
Date: Mon, 31 Oct 2022 19:59:48 +0000
Message-ID: <194819.rc1009811134@nixpkgs.nixlore.dev>
In-Reply-To: <194819.patch.fa25dcb6d815@nixpkgs.nixlore.dev>
References: <194819@nixpkgs.nixlore.dev> <194819.patch.fa25dcb6d815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194819#discussion_r1009811134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/linja-sike/default.nix b/pkgs/data/fonts/linja-sike/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +let
> +  pname = "linja-sike";
> +  version = "5.0";
> +in
> +fetchurl {
> +  name = "${pname}-${version}";
> +  url = "https://wyub.github.io/tokipona/${pname}-5.otf";

```suggestion
  url = "https://wyub.github.io/tokipona/linja-sike-${version}.otf";
```
