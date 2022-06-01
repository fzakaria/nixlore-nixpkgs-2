From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gittyup: init at 1.1.0
Date: Wed, 01 Jun 2022 00:16:33 +0000
Message-ID: <171694.rc886224901@nixpkgs.nixlore.dev>
In-Reply-To: <171694.patch.9419578cff3a@nixpkgs.nixlore.dev>
References: <171694@nixpkgs.nixlore.dev> <171694.patch.9419578cff3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171694#discussion_r886224901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gittyup/default.nix b/pkgs/applications/version-management/gittyup/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +    rm -rf "$out/lib/gittyup/lib"
> +    rm -rf "$out/lib/gittyup/lib64"
> +    rm -rf "$out/lib/gittyup/include"
> +    rm -rf "$out/lib/gittyup/share"
> +
> +    install -d "$out/bin"
> +    ln -s $out/lib/gittyup/Gittyup "$out/bin/gittyup"
> +    chmod 0555 "$out/bin/gittyup"

```suggestion
    chmod 0755 "$out/bin/gittyup"
```
