From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] verilator: 4.210 -> 4.218
Date: Fri, 28 Jan 2022 10:48:56 +0000
Message-ID: <157122.rc794395787@nixpkgs.nixlore.dev>
In-Reply-To: <157122.patch.7b0742157260@nixpkgs.nixlore.dev>
References: <157122@nixpkgs.nixlore.dev> <157122.patch.7b0742157260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157122#discussion_r794395787
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/verilator/default.nix b/pkgs/applications/science/electronics/verilator/default.nix
> @@ -1,25 +1,40 @@
> [...]
> +  version = "4.218";
>  
> -  src = fetchurl {
> -    url = "https://www.veripool.org/ftp/${pname}-${version}.tgz";
> -    sha256 = "sha256-KoIfJeV2aITnwiB2eQgQo4ZyXfMe6erFiGKXezR+IBg=";
> +  src = fetchFromGitHub {
> +    owner = "${pname}";
> +    repo = "${pname}";

```suggestion
    owner = pname;
    repo = pname;
```
