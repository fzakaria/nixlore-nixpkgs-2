From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 11:58:12 +0000
Message-ID: <104662.rc528651750@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528651750
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamin/default.nix b/pkgs/applications/audio/jamin/default.nix
> @@ -3,8 +3,8 @@
> [...]
>  
>  stdenv.mkDerivation rec {
> +  pname = "jamin";
>    version = "0.95.0";
> -  name = "jamin-${version}";
>  
>    src = fetchurl {
>      url = "mirror://sourceforge/jamin/jamin-${version}.tar.gz";

```suggestion
    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";
```
