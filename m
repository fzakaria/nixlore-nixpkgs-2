From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:03:02 +0000
Message-ID: <104662.rc528654369@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528654369
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/squishyball/default.nix b/pkgs/applications/audio/squishyball/default.nix
> @@ -3,12 +3,12 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "squishyball-${rev}";
> -  rev = "19580";
> +  pname = "squishyball";
> +  version = "19580";
>  
>    src = fetchsvn {
>      url = "https://svn.xiph.org/trunk/squishyball";

```suggestion
    url = "https://svn.xiph.org/trunk/${pname}";
```
