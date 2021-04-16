From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jhead: 3.04 -> 3.06.0.1
Date: Fri, 16 Apr 2021 15:32:05 +0000
Message-ID: <119624.rc614930045@nixpkgs.nixlore.dev>
In-Reply-To: <119624.patch.7050620e332e@nixpkgs.nixlore.dev>
References: <119624@nixpkgs.nixlore.dev> <119624.patch.7050620e332e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119624#discussion_r614930045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/jhead/default.nix b/pkgs/tools/graphics/jhead/default.nix
> @@ -1,31 +1,18 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "http://www.sentex.net/~mwandel/jhead/${pname}-${version}.tar.gz";
> -    sha256 = "1j831bqw1qpkbchdriwcy3sgzvbagaj45wlc124fs9bc9z7vp2gg";
> +  src = fetchFromGitHub {
> +    owner = "Matthias-Wandel";
> +    repo = "jhead";
> +    rev = "${version}";

```suggestion
    rev = version;
```
