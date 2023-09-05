From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sssnake: init at 0.3.2
Date: Tue, 05 Sep 2023 18:21:37 +0000
Message-ID: <253441.rc1316245400@nixpkgs.nixlore.dev>
In-Reply-To: <253441.patch.ccc5e0cc3ded@nixpkgs.nixlore.dev>
References: <253441@nixpkgs.nixlore.dev> <253441.patch.ccc5e0cc3ded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253441#discussion_r1316245400
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sssnake/package.nix b/pkgs/by-name/ss/sssnake/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "0.3.2";
> +  src = fetchFromGitHub {
> +    owner = "angeljumbo";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-zkErOV6Az0kJdwyXzMCnVW1997zpAB79TBvf/41Igic=";
> +  };
> +  nativeBuildInputs = [ncurses];

```suggestion
  buildInputs = [ncurses];
```

Found this with `strictDeps = true;`.
