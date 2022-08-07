From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq-desktop: 1.9.1 -> 1.9.4
Date: Sun, 07 Aug 2022 20:11:29 +0000
Message-ID: <185490.rc939716936@nixpkgs.nixlore.dev>
In-Reply-To: <185490.patch.bf068c01d991@nixpkgs.nixlore.dev>
References: <185490@nixpkgs.nixlore.dev> <185490.patch.bf068c01d991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185490#discussion_r939716936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bisq-desktop/default.nix b/pkgs/applications/blockchains/bisq-desktop/default.nix
> @@ -34,11 +34,11 @@ let
> [...]
>    pname = "bisq-desktop";
> -  version = "1.9.1";
> +  version = "1.9.4";
>  
>    src = fetchurl {
>      url = "https://github.com/bisq-network/bisq/releases/download/v${version}/Bisq-64bit-${version}.deb";
> -    sha256 = "0gzfcp255z542adk1g6gsmfpp5zpivv6n1f5kzqgwgm5qmr24049";
> +    sha256 = "8CgbJ5gfzIEh5ppwvQxYz1IES7Dd4MZCac0uVLh/YaY=";

```suggestion
    sha256 = "sha256-8CgbJ5gfzIEh5ppwvQxYz1IES7Dd4MZCac0uVLh/YaY=";
```
base64 encoded hashes without prefix are forbidden
