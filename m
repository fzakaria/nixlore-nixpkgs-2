From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] web-ext: build with NODE_ENV=production
Date: Fri, 15 Dec 2023 20:42:02 +0000
Message-ID: <256175.rc1428461986@nixpkgs.nixlore.dev>
In-Reply-To: <256175.patch.9106a37f45bf@nixpkgs.nixlore.dev>
References: <256175@nixpkgs.nixlore.dev> <256175.patch.9106a37f45bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256175#discussion_r1428461986
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/web-ext/default.nix b/pkgs/development/tools/web-ext/default.nix
> @@ -16,6 +16,13 @@ buildNpmPackage rec {
>  
>    npmDepsHash = "sha256-KPBKUjCxva11w/E+Qhlx+1vikpCL7Hr9MiKenYHEVSU=";
>  
> +  # web-ext defaults to development builds:
> +  #   https://github.com/mozilla/web-ext/blob/master/CONTRIBUTING.md#build-web-ext

```suggestion
  # https://github.com/mozilla/web-ext/blob/master/CONTRIBUTING.md#build-web-ext
```
