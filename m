From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironwail: init at 0.7.0
Date: Tue, 13 Jun 2023 10:26:52 +0000
Message-ID: <237506.rc1227896978@nixpkgs.nixlore.dev>
In-Reply-To: <237506.patch.d6843dc8c3cd@nixpkgs.nixlore.dev>
References: <237506@nixpkgs.nixlore.dev> <237506.patch.d6843dc8c3cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237506#discussion_r1227896978
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ironwail/default.nix b/pkgs/games/ironwail/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "ironwail";
> +  version = "0.7.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/andrei-drexler/ironwail/archive/refs/tags/v${version}.tar.gz";
> +    sha256 = "sha256-NBG0wwQWqyGWQYJmiLKfxGxpDJLw7Kwf4EnYd33dOpU=";

```suggestion
    hash = "sha256-NBG0wwQWqyGWQYJmiLKfxGxpDJLw7Kwf4EnYd33dOpU=";
```
