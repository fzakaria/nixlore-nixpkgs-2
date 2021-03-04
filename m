From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbonsai: init at 1.0.0
Date: Thu, 04 Mar 2021 15:55:20 +0000
Message-ID: <115062.rc587590260@nixpkgs.nixlore.dev>
In-Reply-To: <115062.patch.75078f712d5c@nixpkgs.nixlore.dev>
References: <115062@nixpkgs.nixlore.dev> <115062.patch.75078f712d5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115062#discussion_r587590260
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/cbonsai/default.nix b/pkgs/games/cbonsai/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ ncurses ];
> +  installFlags = [ "PREFIX=$(out)" ];
> +
> +  passthru.updateScript = nix-update-script { attrPath = pname; };
> +
> +  meta = with lib; {
> +    description = "grow bonsai trees in your terminal";

```suggestion
    description = "Grow bonsai trees in your terminal";
```
