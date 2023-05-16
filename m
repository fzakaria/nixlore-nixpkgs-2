From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wapp: init at 1.0
Date: Tue, 16 May 2023 12:55:10 +0000
Message-ID: <231178.rc1195122449@nixpkgs.nixlore.dev>
In-Reply-To: <231178.patch.2df23a6b37c9@nixpkgs.nixlore.dev>
References: <231178@nixpkgs.nixlore.dev> <231178.patch.2df23a6b37c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231178#discussion_r1195122449
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wapp/default.nix b/pkgs/development/libraries/wapp/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +tcl.mkTclDerivation {
> +  pname = "wapp";
> +  version = "unstable-2023-05-05";
> +
> +  src = fetchurl {
> +    url = "https://wapp.tcl-lang.org/home/raw/72d0d081e3e6a4aea91ddf429a85cbdf40f9a32d46cccfe81bb75ee50e6cf9cf?at=wapp.tcldir?ci=9d3368116c59ef16";
> +    sha256 = "sha256-poG7dvaiOXMi4oWMQ5t3v7SYEqZLUY/TsWXrTL62xd0=";

```suggestion
    hash = "sha256-poG7dvaiOXMi4oWMQ5t3v7SYEqZLUY/TsWXrTL62xd0=";
```
