From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lingua-franca: init with 0.1.0
Date: Fri, 05 Nov 2021 20:32:47 +0000
Message-ID: <144794.rc743961154@nixpkgs.nixlore.dev>
In-Reply-To: <144794.patch.c7f2520b2a2e@nixpkgs.nixlore.dev>
References: <144794@nixpkgs.nixlore.dev> <144794.patch.c7f2520b2a2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144794#discussion_r743961154
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/lingua-franca/default.nix b/pkgs/development/compilers/lingua-franca/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +in
> +stdenv.mkDerivation {
> +  name = "lfc";
> +  version = version;
> +
> +  src = fetchTarball {
> +    url = "https://github.com/lf-lang/lingua-franca/releases/download/nightly/lfc_nightly_20211103-050218.tar.gz";
> +    sha256 = "sha256:0813jkmy1d9r2a2cmqynx9ngii50d9d6q89y1mq7za0i9hcq1llj";

```suggestion
    sha256 = "0813jkmy1d9r2a2cmqynx9ngii50d9d6q89y1mq7za0i9hcq1llj";
```
