From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] pkgs/development: switch to fetchFromGitHub part 5
Date: Sat, 13 Nov 2021 18:28:15 +0000
Message-ID: <144128.rc748751230@nixpkgs.nixlore.dev>
In-Reply-To: <144128.patch.60cee1103dc0@nixpkgs.nixlore.dev>
References: <144128@nixpkgs.nixlore.dev> <144128.patch.60cee1103dc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144128#discussion_r748751230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nco/default.nix b/pkgs/development/libraries/nco/default.nix
> @@ -1,11 +1,13 @@
> [...]
>    version = "5.0.3";
>  
> -  src = fetchzip {
> -    url = "https://github.com/nco/nco/archive/${version}.tar.gz";
> +  src = fetchFromGitHub {
> +    owner = "nco";
> +    repo = "nco";
> +    rev = "${version}";

```suggestion
    rev = version;
```
