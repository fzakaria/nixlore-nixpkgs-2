From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tempo: 1.1.0 -> 1.4.1, add NixOS module
Date: Sun, 19 Jun 2022 14:24:04 +0000
Message-ID: <178249.rc901114566@nixpkgs.nixlore.dev>
In-Reply-To: <178249.patch.3425e4826ce8@nixpkgs.nixlore.dev>
References: <178249@nixpkgs.nixlore.dev> <178249.patch.3425e4826ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178249#discussion_r901114566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tracing/tempo/default.nix b/pkgs/servers/tracing/tempo/default.nix
> @@ -1,18 +1,28 @@
> [...]
>  
>    src = fetchFromGitHub {
>      rev = "v${version}";
>      owner = "grafana";
>      repo = "tempo";
> -    sha256 = "sha256-qKsgcc62HTwl7Usmp8zk4vKDo4XEJnwL+A3hoLhgBkk=";
> +    sha256 = "sha256-kxR+xwhthsK3gThs0jPJfWlsRG35kCuWvKH3Wr7ENTs=";
> +    fetchSubmodules = true;

```suggestion
    fetchSubmodules = true;
    sha256 = "sha256-kxR+xwhthsK3gThs0jPJfWlsRG35kCuWvKH3Wr7ENTs=";
```
