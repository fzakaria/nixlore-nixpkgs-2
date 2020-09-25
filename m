From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber: init at 2020-09-23
Date: Fri, 25 Sep 2020 05:36:17 +0000
Message-ID: <98630.rc494757415@nixpkgs.nixlore.dev>
In-Reply-To: <98630.patch.179360d4196f@nixpkgs.nixlore.dev>
References: <98630@nixpkgs.nixlore.dev> <98630.patch.179360d4196f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98630#discussion_r494757415
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/amber/default.nix b/pkgs/tools/graphics/amber/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    rev = "fd3cabd8b5fc43ce83884ac06486c283b9902b4f";
> +    sha256 = "1h3smicw5gzpa17syb30085zccydzs4f41fl30bcmiipdn2xfpjr";
> +  };
> +
> +in
> +stdenv.mkDerivation rec {
> +  pname = "amber";
> +  version = "2020-09-23";

```suggestion
  version = "unstable-2020-09-23";
```
