From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] open-jtalk: init at 1.11
Date: Fri, 07 Feb 2025 19:58:24 +0000
Message-ID: <203607.rc1947115530@nixpkgs.nixlore.dev>
In-Reply-To: <203607.patch.9965c1492255@nixpkgs.nixlore.dev>
References: <203607@nixpkgs.nixlore.dev> <203607.patch.9965c1492255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203607#discussion_r1947115530
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/hts-engine/package.nix b/pkgs/by-name/ht/hts-engine/package.nix
> @@ -0,0 +1,22 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "hts-engine";
> +  version = "1.10";
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/hts-engine/hts_engine%20API/hts_engine_API-${version}/hts_engine_API-${version}.tar.gz";

```suggestion
    url = "mirror://sourceforge/hts-engine/hts_engine%20API/hts_engine_API-${finalAttrs.version}/hts_engine_API-${finalAttrs.version}.tar.gz";
```
