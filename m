From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtorrent-jesec: init at 0.9.8-r11
Date: Fri, 30 Apr 2021 12:31:44 +0000
Message-ID: <121058.rc623839977@nixpkgs.nixlore.dev>
In-Reply-To: <121058@nixpkgs.nixlore.dev>
References: <121058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121058#discussion_r623839977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/p2p/jesec-rtorrent/default.nix b/pkgs/tools/networking/p2p/jesec-rtorrent/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +, xmlrpc_c
> +, nlohmann_json
> +, xmlRpcSupport ? true
> +, jsonRpcSupport ? true
> +}:
> +let inherit (lib) optional optionalString;
> +in
> +stdenv.mkDerivation rec {

```suggestion
let inherit (lib) optional;
in
stdenv.mkDerivation rec {
```
