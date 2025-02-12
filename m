From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readexe: init at 0.1.3
Date: Wed, 12 Feb 2025 17:49:53 +0000
Message-ID: <247799.rc1953142987@nixpkgs.nixlore.dev>
In-Reply-To: <247799.patch.1e68e18065db@nixpkgs.nixlore.dev>
References: <247799@nixpkgs.nixlore.dev> <247799.patch.1e68e18065db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247799#discussion_r1953142987
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readexe/package.nix b/pkgs/by-name/re/readexe/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "readexe";
> +  version = "0.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "segin";
> +    repo = "readexe";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```

https://github.com/NixOS/nixpkgs/pull/355973
