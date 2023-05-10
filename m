From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] koreader: 2022.08 -> 2023.04
Date: Wed, 10 May 2023 18:03:43 +0000
Message-ID: <230938.rc1190243196@nixpkgs.nixlore.dev>
In-Reply-To: <230938.patch.4690a4f450dc@nixpkgs.nixlore.dev>
References: <230938@nixpkgs.nixlore.dev> <230938.patch.4690a4f450dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230938#discussion_r1190243196
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
> @@ -1,24 +1,33 @@
> [...]
> +stdenv.mkDerivation rec {
>    pname = "koreader";
> -  version = "2022.08";
> +  version = "2023.04";
>  
>    src = fetchurl {
>      url =
>        "https://github.com/koreader/koreader/releases/download/v${version}/koreader-${version}-amd64.deb";

```suggestion
    url = "https://github.com/koreader/koreader/releases/download/v${version}/koreader-${version}-amd64.deb";
```
