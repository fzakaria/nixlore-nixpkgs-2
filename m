From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Tue, 19 Dec 2023 00:29:59 +0000
Message-ID: <217229.rc1430780126@nixpkgs.nixlore.dev>
In-Reply-To: <217229@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1430780126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/tests/clap/default.nix b/pkgs/development/tools/zigmod/tests/clap/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    hash = "sha256-mvUqK3OuEI3wx+AG33iM3Isrpa0Vfa9zKDggDn0X7zQ=";
> +  };
> +  manifestFile = fetchurl {
> +    url = "file:///" + ./zigmod.yml;
> +    hash = "sha256-+d4CE01/B4JJ7rNvhbe5mefJu/+rSJ+AoB28mG4forw=";
> +  };
> +
> +  depsOutputHash = "sha256-3tb2/nqaWMXfx8FskhuqxNhmY/VSsn6ZIhlmCjfW238=";

```suggestion
  depsOutputHash = "sha256-Hxi4bu97eeIx9E5uM7pF36oDe7Tgmk7t1dQiOi22BdQ=";
```
according to ofborg
