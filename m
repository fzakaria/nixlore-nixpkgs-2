From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] junixsocket: 1.3 -> 2.3.4
Date: Sun, 11 Jul 2021 21:17:31 +0000
Message-ID: <98130.rc667536670@nixpkgs.nixlore.dev>
In-Reply-To: <98130.patch.864317170e29@nixpkgs.nixlore.dev>
References: <98130@nixpkgs.nixlore.dev> <98130.patch.864317170e29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98130#discussion_r667536670
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/junixsocket/default.nix b/pkgs/development/libraries/java/junixsocket/default.nix
> @@ -1,42 +1,44 @@
> [...]
> +  pname = "junixsocket";
> +  version = "2.3.4";
>    src = fetchurl {
> -    url = "https://storage.googleapis.com/google-code-archive-downloads/v2/code.google.com/junixsocket/${name}-src.tar.bz2";
> -    sha256 = "0c6p8vmiv5nk8i6g1hgivnl3mpb2k3lhjjz0ss9dlirisfrxf1ym";
> +    url = "https://github.com/kohlschutter/junixsocket/releases/download/${pname}-parent-${version}/${pname}-dist-${version}-bin.tar.gz";
> +    sha256 = "0zmvc5ddlch1s6yd88m0wfkwpddksjlkdcg0jzn5vf6cqdds020w";
>    };

```suggestion
```
