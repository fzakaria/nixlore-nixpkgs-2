From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmserve: init at 1.0.0
Date: Thu, 03 Aug 2023 21:37:31 +0000
Message-ID: <228659.rc1283745016@nixpkgs.nixlore.dev>
In-Reply-To: <228659.patch.7079aa85667b@nixpkgs.nixlore.dev>
References: <228659@nixpkgs.nixlore.dev> <228659.patch.7079aa85667b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228659#discussion_r1283745016
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wasmserve/default.nix b/pkgs/development/tools/wasmserve/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "wasmserve";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "hajimehoshi";
> +    repo = "wasmserve";
> +    rev = "v${version}";
> +    sha256 = "sha256-KlCbUre6yIorE1ZM++Rto8vgwVGsC1wZj1xCd3AwQy0=";

```suggestion
    hash = "sha256-KlCbUre6yIorE1ZM++Rto8vgwVGsC1wZj1xCd3AwQy0=";
```
