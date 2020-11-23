From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:06:25 +0000
Message-ID: <104662.rc528656195@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528656195
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/afuse/default.nix b/pkgs/os-specific/linux/afuse/default.nix
> @@ -1,7 +1,8 @@
> [...]
>  
>  stdenv.mkDerivation {
> -  name = "afuse-0.4.1";
> +  pname = "afuse";
> +  version = "0.4.1";
>  
>    src = fetchurl {
>      url = "https://github.com/pcarrier/afuse/archive/v0.4.1.tar.gz";

```suggestion
    url = "https://github.com/pcarrier/${pname}/archive/v${version}.tar.gz";
```
