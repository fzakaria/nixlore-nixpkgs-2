From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readexe: init at 0.1.3
Date: Tue, 11 Feb 2025 13:43:11 +0000
Message-ID: <247799.rc1950879543@nixpkgs.nixlore.dev>
In-Reply-To: <247799.patch.1e68e18065db@nixpkgs.nixlore.dev>
References: <247799@nixpkgs.nixlore.dev> <247799.patch.1e68e18065db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247799#discussion_r1950879543
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readexe/package.nix b/pkgs/by-name/re/readexe/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "readexe";
> +  version = "0.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "segin";
> +    repo = "readexe";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
