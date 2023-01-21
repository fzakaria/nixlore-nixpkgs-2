From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gaiad package to support cosmos network transactions
Date: Sat, 21 Jan 2023 05:56:00 +0000
Message-ID: <210491.rc1083248777@nixpkgs.nixlore.dev>
In-Reply-To: <210491.patch.fe24c2eaefe4@nixpkgs.nixlore.dev>
References: <210491@nixpkgs.nixlore.dev> <210491.patch.fe24c2eaefe4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210491#discussion_r1083248777
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/gaiad/default.nix b/pkgs/applications/blockchains/gaiad/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +in
> +buildGoModule rec {
> +  pname = "gaia";
> +  version = "7.1.0";
> +
> +  src = fetchzip {
> +    url = "https://github.com/cosmos/${pname}/archive/refs/tags/v${version}.zip";
> +    sha256 = "sha256-hsDqDASwTPIb1BGOqa9nu4C5Y5q3hBoXYhkAFY7B9Cs=";

```suggestion
    hash = "sha256-hsDqDASwTPIb1BGOqa9nu4C5Y5q3hBoXYhkAFY7B9Cs=";
```
