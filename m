From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmctl: 1.8.2 -> 1.9.1
Date: Wed, 27 Jul 2022 12:41:08 +0000
Message-ID: <183093.rc931012604@nixpkgs.nixlore.dev>
In-Reply-To: <183093.patch.4517d73a9eaa@nixpkgs.nixlore.dev>
References: <183093@nixpkgs.nixlore.dev> <183093.patch.4517d73a9eaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183093#discussion_r931012604
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cmctl/default.nix b/pkgs/applications/networking/cluster/cmctl/default.nix
> @@ -2,33 +2,49 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "cert-manager";
> -    repo = "cert-manager";
> -    rev = "v${version}";
> -    sha256 = "sha256-sfC1acnCrcQ4A1tXXcjh47Af6xeJqjdGXy0gK21ZSFg=";
> +    repo  = "cert-manager";
> +    rev   = "v${version}";
> +    hash  = "sha256-Z1aJ18X4mfJPlCPBC7QgfdX5Tk4+PK8mYoJZhGwz9ec=";

```suggestion
    repo = "cert-manager";
    rev = "v${version}";
    hash = "sha256-Z1aJ18X4mfJPlCPBC7QgfdX5Tk4+PK8mYoJZhGwz9ec=";
```
