From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stylish: fix missing dependencies
Date: Mon, 09 Jan 2023 04:12:19 +0000
Message-ID: <209728.rc1064273739@nixpkgs.nixlore.dev>
In-Reply-To: <209728.patch.c750dc1a80b3@nixpkgs.nixlore.dev>
References: <209728@nixpkgs.nixlore.dev> <209728.patch.c750dc1a80b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209728#discussion_r1064273739
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stylish/default.nix b/pkgs/applications/misc/stylish/default.nix
> @@ -1,12 +1,21 @@
> [...]
> +  wget,
>  }:
> -
>  stdenvNoCC.mkDerivation rec {
>    pname = "stylish";
>    version = "unstable-2022-12-05";
>  
> +  nativeBuildInputs = [makeWrapper];

```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
