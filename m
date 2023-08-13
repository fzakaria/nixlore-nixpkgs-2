From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leafnode: 20121101 -> 20140727; leafnode1: init at 1.12
Date: Sun, 13 Aug 2023 02:59:39 +0000
Message-ID: <248394.rc1292622810@nixpkgs.nixlore.dev>
In-Reply-To: <248394.patch.dbb92e44c625@nixpkgs.nixlore.dev>
References: <248394@nixpkgs.nixlore.dev> <248394.patch.dbb92e44c625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248394#discussion_r1292622810
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/news/leafnode/default.nix b/pkgs/servers/news/leafnode/default.nix
> @@ -15,24 +19,26 @@ stdenv.mkDerivation {
> [...]
>    buildInputs = [ pcre libxcrypt ];
>  
>    meta = {
> -    homepage = "http://leafnode.sourceforge.net/";
> -    description = "Implementation of a store & forward NNTP proxy";
> +    homepage = "https://leafnode.sourceforge.io/index.shtml";
> +    description =
> +      "Implementation of a store & forward NNTP proxy, under development";

```suggestion
    description = "Implementation of a store & forward NNTP proxy, under development";
```
