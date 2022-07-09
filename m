From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: build from source
Date: Sat, 09 Jul 2022 10:12:46 +0000
Message-ID: <180798.rc917251162@nixpkgs.nixlore.dev>
In-Reply-To: <180798.patch.baed548bcf90@nixpkgs.nixlore.dev>
References: <180798@nixpkgs.nixlore.dev> <180798.patch.baed548bcf90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180798#discussion_r917251162
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
> @@ -1,48 +1,40 @@
> [...]
> -  });
> +  version = "0.47.5";
>  
> -  nativeBuildInputs = [ makeWrapper ];
> +  src = fetchFromGitHub {
> +    owner = "navidrome";
> +    repo = "navidrome";
> +    rev = "v${version}";

```
> trying https://github.com/navidrome/navidrome/archive/v22.11pre-git.tar.gz
```

You're referencing the wrong version, from the wrong scope.
