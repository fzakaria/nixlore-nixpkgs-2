From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dcc: init at 2.3.168
Date: Tue, 06 Jun 2023 09:25:49 +0000
Message-ID: <141712.rc1219271931@nixpkgs.nixlore.dev>
In-Reply-To: <141712.patch.28373e873e69@nixpkgs.nixlore.dev>
References: <141712@nixpkgs.nixlore.dev> <141712.patch.28373e873e69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141712#discussion_r1219271931
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/dcc/default.nix b/pkgs/servers/mail/dcc/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "dcc";
> +  version = "2.3.168";
> +
> +  src = fetchurl {
> +    url = "https://www.dcc-servers.net/dcc/source/old/${pname}-${version}.tar.Z";
> +    sha256 = "sha256-P8kyMls2pGqTJYvapIPQDuOoJr6h0A3gT26Ez76mO8I=";

```suggestion
    hash = "sha256-P8kyMls2pGqTJYvapIPQDuOoJr6h0A3gT26Ez76mO8I=";
```
