From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:05:32 +0000
Message-ID: <104662.rc528655728@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528655728
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/elvis/default.nix b/pkgs/applications/editors/elvis/default.nix
> @@ -1,7 +1,8 @@
> [...]
>  
>  stdenv.mkDerivation {
> -  name = "elvis-2.2_0";
> +  pname = "elvis";
> +  version = "2.2_0";
>  
>    src = fetchurl {
>      url = "http://www.the-little-red-haired-girl.org/pub/elvis/elvis-2.2_0.tar.gz";

```suggestion
    url = "http://www.the-little-red-haired-girl.org/pub/${pname}/${pname}-${version}.tar.gz";
```
