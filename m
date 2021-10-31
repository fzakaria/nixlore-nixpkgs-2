From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] pkgs/development: switch to fetchFromGitHub part 4
Date: Sun, 31 Oct 2021 21:32:56 +0000
Message-ID: <143900.rc739878951@nixpkgs.nixlore.dev>
In-Reply-To: <143900.patch.fd5bbfd0b797@nixpkgs.nixlore.dev>
References: <143900@nixpkgs.nixlore.dev> <143900.patch.fd5bbfd0b797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143900#discussion_r739878951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lwt/default.nix b/pkgs/development/ocaml-modules/lwt/default.nix
> @@ -12,9 +12,11 @@ buildDunePackage rec {
> [...]
>  
> -  src = fetchzip {
> -    url = "https://github.com/ocsigen/${pname}/archive/${version}.tar.gz";
> -    sha256 = "0cq2qy23sa1a5zk6nja3c652mp29i84yfrkcwks6i8sdqwli36jy";
> +  src = fetchFromGitHub {
> +    owner = "ocsigen";
> +    repo = "lwt";
> +    rev = "5.4.1";

```suggestion
    rev = version;
```
