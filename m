From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Adding mdfmt package
Date: Wed, 24 Aug 2022 07:25:12 +0000
Message-ID: <188040.rc953443992@nixpkgs.nixlore.dev>
In-Reply-To: <188040.patch.d1237874831d@nixpkgs.nixlore.dev>
References: <188040@nixpkgs.nixlore.dev> <188040.patch.d1237874831d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188040#discussion_r953443992
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mdfmt/default.nix b/pkgs/development/tools/mdfmt/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +buildGoModule rec {
> +  pname = "mdfmt";
> +  version = "29e3d55";
> +
> +  src = fetchFromGitHub {
> +    owner = "moorereason";
> +    repo = "mdfmt";
> +    rev = "v${version}";

```suggestion
    rev = "29e3d55cbe5af4cfc31b172aed1d69b9a5a22c5b";
```
