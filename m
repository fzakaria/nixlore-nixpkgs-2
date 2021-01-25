From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfrog-cli: init at 1.43.2
Date: Mon, 25 Jan 2021 17:30:04 +0000
Message-ID: <110339.rc563907187@nixpkgs.nixlore.dev>
In-Reply-To: <110339.patch.23d72b12a450@nixpkgs.nixlore.dev>
References: <110339@nixpkgs.nixlore.dev> <110339.patch.23d72b12a450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110339#discussion_r563907187
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/jfrog-cli/default.nix b/pkgs/development/tools/misc/jfrog-cli/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  # Most of them seem to require network access.
> +  doCheck = false;
> +
> +  postInstall = ''
> +    mv $out/bin/jfrog-cli $out/bin/jfrog
> +    ln -s $out/bin/jfrog $out/bin/jfrog-cli

```suggestion
    ln -s $out/bin/jfrog-cli $out/bin/jfrog
```
