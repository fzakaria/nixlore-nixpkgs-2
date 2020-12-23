From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yj: 4.0.0 -> 5.0.0
Date: Wed, 23 Dec 2020 20:02:20 +0000
Message-ID: <107484.rc548190797@nixpkgs.nixlore.dev>
In-Reply-To: <107484.patch.2a9b003ca794@nixpkgs.nixlore.dev>
References: <107484@nixpkgs.nixlore.dev> <107484.patch.2a9b003ca794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107484#discussion_r548190797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yj/default.nix b/pkgs/development/tools/yj/default.nix
> @@ -1,20 +1,20 @@
> [...]
>  
> -  goPackagePath = "github.com/sclevine/yj";
> -
> -  src = fetchgit {
> +  src = fetchFromGitHub {
> +    owner = "sclevine";
> +    repo = "yj";
>      inherit rev;

```suggestion
    rev = "c4c13b7641389c76ea028b48091f851f3efb6376";
```
