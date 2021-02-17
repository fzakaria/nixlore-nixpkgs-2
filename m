From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cqrlog: init at 2.5.2
Date: Wed, 17 Feb 2021 20:15:10 +0000
Message-ID: <113228.rc577913668@nixpkgs.nixlore.dev>
In-Reply-To: <113228.patch.055345eb8938@nixpkgs.nixlore.dev>
References: <113228@nixpkgs.nixlore.dev> <113228.patch.055345eb8938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113228#discussion_r577913668
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/cqrlog/default.nix b/pkgs/applications/radio/cqrlog/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +    "PP=fpc"
> +    "DESTDIR=$(out)"
> +  ];
> +
> +  postFixup = ''
> +    # Needed for sqldb to find and load libmysqlclient
> +    libmysqlclient=$(find "${mysql57}/lib" -name "libmysqlclient.so.*" | tail -n1)
> +    echo "Adding \`$libmysqlclient\` to binary..."

```suggestion
```
