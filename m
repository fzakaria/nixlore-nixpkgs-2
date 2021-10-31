From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marble-marcher: init at unstable-2019-04-22
Date: Sun, 31 Oct 2021 22:45:23 +0000
Message-ID: <144037.rc739886971@nixpkgs.nixlore.dev>
In-Reply-To: <144037.r793768273@nixpkgs.nixlore.dev>
References: <144037@nixpkgs.nixlore.dev> <144037.r793768273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144037#discussion_r739886971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/MarbleMarcher/default.nix b/pkgs/games/MarbleMarcher/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +      printf 'exec -a "$0" %s/bin/%s "$@"\n' "'$out'" ${esc (esc unwrappedName)}
> +    ) > ${esc pname}
> +
> +    chmod +x -- ${esc pname}
> +  '';
> +
> +  installPhase = ''
> +    set -eu || exit

```suggestion
```
