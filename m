From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluxcd: add updateScript
Date: Wed, 22 Sep 2021 12:14:15 +0000
Message-ID: <138776.rc713878156@nixpkgs.nixlore.dev>
In-Reply-To: <138776.patch.36aac6338762@nixpkgs.nixlore.dev>
References: <138776@nixpkgs.nixlore.dev> <138776.patch.36aac6338762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138776#discussion_r713878156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/fluxcd/default.nix b/pkgs/applications/networking/cluster/fluxcd/default.nix
> @@ -2,24 +2,25 @@
> [...]
> +  inherit version;
>  
>    src = fetchFromGitHub {
>      owner = "fluxcd";
>      repo = "flux2";
>      rev = "v${version}";
> -    sha256 = "0kcdx4ldnshk4pqq37a7p08xr5cpsjrbrifk9fc3jbiw39m09mhf";
> +    sha256 = pkgSha256;

```suggestion
    sha256 = sha256;
```
