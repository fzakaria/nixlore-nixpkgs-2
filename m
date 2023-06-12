From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mermaid-filter: init at 1.4.6
Date: Mon, 12 Jun 2023 13:18:11 +0000
Message-ID: <236667.rc1226654719@nixpkgs.nixlore.dev>
In-Reply-To: <236667.patch.0de6d03421dc@nixpkgs.nixlore.dev>
References: <236667@nixpkgs.nixlore.dev> <236667.patch.0de6d03421dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236667#discussion_r1226654719
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mermaid-filter/default.nix b/pkgs/tools/misc/mermaid-filter/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-5MKiUeiqEeWicOIdqOJ22x3VswYKiK4RSxZRzJntO6M=";
> +  };
> +
> +  npmDepsHash = "sha256-pnylo3dPgj7aD5czTWSV+uP5Cj8rVAsjZYoJ/WPRuuc=";
> +
> +  nativeBuildInputs = [ buildPackages.makeWrapper ];

```suggestion
  nativeBuildInputs = [ buildPackages.makeWrapper ];
```
```suggestion
  nativeBuildInputs = [
    makeWrapper
  ];
```
We can call `makeWrapper` directly.
