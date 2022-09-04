From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pomerium: 0.17.1 -> 0.19.0
Date: Sun, 04 Sep 2022 22:13:22 +0000
Message-ID: <187775.rc962376141@nixpkgs.nixlore.dev>
In-Reply-To: <187775.patch.16215285cd14@nixpkgs.nixlore.dev>
References: <187775@nixpkgs.nixlore.dev> <187775.patch.16215285cd14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187775#discussion_r962376141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/envoy/default.nix b/pkgs/servers/http/envoy/default.nix
> @@ -85,8 +82,8 @@ buildBazelPackage rec {
>  
>    fetchAttrs = {
>      sha256 = {
> -      x86_64-linux = "sha256-/SA+WFHcMjk6iLwuEmuBIzy3pMhw7TThIEx292dv6IE=";
> -      aarch64-linux = "sha256-0XdeirdIP7+nKy8zZbr2uHN2RZ4ZFOJt9i/+Ow1s/W4=";
> +      x86_64-linux = "sha256:0y3gpvx148bnn6kljdvkg99m681vw39l0avrhvncbf62hvpifqkw";
> +      aarch64-linux = "sha256:0lln5mdlskahz5hb4w268ys2ksy3051drrwlhracmk4i7rpm7fq3";

```suggestion
      x86_64-linux = "0y3gpvx148bnn6kljdvkg99m681vw39l0avrhvncbf62hvpifqkw";
      aarch64-linux = "0lln5mdlskahz5hb4w268ys2ksy3051drrwlhracmk4i7rpm7fq3";
```
