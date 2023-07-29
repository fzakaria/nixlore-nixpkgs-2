From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confy: 0.6.5 -> 0.7.0
Date: Sat, 29 Jul 2023 20:09:08 +0000
Message-ID: <246048.rc1278388927@nixpkgs.nixlore.dev>
In-Reply-To: <246048.patch.6678a5ad5f04@nixpkgs.nixlore.dev>
References: <246048@nixpkgs.nixlore.dev> <246048.patch.6678a5ad5f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246048#discussion_r1278388927
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/confy/default.nix b/pkgs/applications/misc/confy/default.nix
> @@ -16,14 +16,15 @@
> [...]
>    pname = "confy";
> -  version = "0.6.5";
> +  version = "0.7.0";
>  
>    src = fetchurl {
>      url = "https://git.sr.ht/~fabrixxm/confy/archive/${version}.tar.gz";
> -    sha256 = "sha256-zfuwOZBSGQzJUc36M6C5wSHarLbPFqayQVFo+WbVo7k=";
> +    sha256 = "sha256-ZvIzgCMDfUW9g+qmY0ZIUoEF0PeVmINjOPwilmFzWDk=";

```suggestion
    hash = "sha256-ZvIzgCMDfUW9g+qmY0ZIUoEF0PeVmINjOPwilmFzWDk=";
```
