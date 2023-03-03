From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] naev: 0.5.0 -> 0.10.4
Date: Fri, 03 Mar 2023 17:29:01 +0000
Message-ID: <217863.rc1124792093@nixpkgs.nixlore.dev>
In-Reply-To: <217863.patch.bb45fbc2cdf5@nixpkgs.nixlore.dev>
References: <217863@nixpkgs.nixlore.dev> <217863.patch.bb45fbc2cdf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217863#discussion_r1124792093
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/naev/default.nix b/pkgs/games/naev/default.nix
> @@ -1,42 +1,87 @@
> [...]
>  
> -  srcData = fetchurl {
> -    url = "mirror://sourceforge/naev/ndata-${version}";
> -    sha256 = "0l05xxbbys3j5h6anvann2vylhp6hnxnzwpcaydaff8fpbbyi6r6";
> +  src = fetchFromGitHub {
> +    owner = "naev";
> +    repo = "naev";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
