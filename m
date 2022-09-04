From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pomerium: 0.17.1 -> 0.19.0
Date: Sun, 04 Sep 2022 22:14:42 +0000
Message-ID: <187775.rc962376248@nixpkgs.nixlore.dev>
In-Reply-To: <187775.patch.0b16c98205c0@nixpkgs.nixlore.dev>
References: <187775@nixpkgs.nixlore.dev> <187775.patch.0b16c98205c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187775#discussion_r962376248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/pomerium/common.nix b/pkgs/servers/http/pomerium/common.nix
> @@ -0,0 +1,27 @@
> [...]
> +{
> +  inherit version vendorSha256 yarnSha256;
> +
> +  src = fetchFromGitHub {
> +    owner = "pomerium";
> +    repo = "pomerium";
> +    rev = "v${version}";
> +    sha256 = srcSha256;

```suggestion
{
  version = "0.19.0";
  vendorSha256 = "1p78nb7bryvs7p5iq6ihylflyjia60x4hd9c62ffwz37dwqlbi33";
  yarnSha256 = "1n6swanrds9hbd4yyfjzpnfhsb8fzj1pwvvcg3w7b1cgnihclrmv";

  src = fetchFromGitHub {
    owner = "pomerium";
    repo = "pomerium";
    rev = "v${version}";
    sha256 = "0s5ji1iywymzxlv89y3ivl5vngkifhbpidpwxdrh969l3c5r4klf";;
```
