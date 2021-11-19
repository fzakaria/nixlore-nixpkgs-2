From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pkgs/development: switch to fetchFromGitHub part 3
Date: Fri, 19 Nov 2021 16:09:56 +0000
Message-ID: <143870.rc753330359@nixpkgs.nixlore.dev>
In-Reply-To: <143870.patch.a4fbb5f7d030@nixpkgs.nixlore.dev>
References: <143870@nixpkgs.nixlore.dev> <143870.patch.a4fbb5f7d030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143870#discussion_r753330359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/pa_bench/default.nix b/pkgs/development/ocaml-modules/pa_bench/default.nix
> @@ -1,14 +1,16 @@
> [...]
>  
> -  src = fetchurl {
> -    url = "https://github.com/janestreet/pa_bench/archive/${version}.tar.gz";
> -    sha256 = "1cd6291gdnk6h8ziclg6x3if8z5xy67nfz9gx8sx4k2cwv0j29k5";
> +  src = fetchFromGitHub {
> +    owner = "janestreet";
> +    repo = "pa_bench";
> +    rev = "113.00.00";

```suggestion
    rev = version;
```
