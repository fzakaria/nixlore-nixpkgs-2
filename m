From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: init at 15.1.1
Date: Sun, 09 Oct 2022 22:01:05 +0000
Message-ID: <194942.rc990846040@nixpkgs.nixlore.dev>
In-Reply-To: <194942.patch.0c8d67f641b1@nixpkgs.nixlore.dev>
References: <194942@nixpkgs.nixlore.dev> <194942.patch.0c8d67f641b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194942#discussion_r990846040
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/balena-cli/default.nix b/pkgs/tools/admin/balena-cli/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +      '';
> +
> +      homepage = "https://github.com/balena-io/balena-cli";
> +      changelog = "https://github.com/balena-io/balena-cli/blob/v${version}/CHANGELOG.md";
> +
> +      license = licenses.asl20;
> +      maintainers = [ maintainers.kalebpace ];
> +      platforms = platforms.all;

```suggestion
      platforms = with platforms; linux ++ darwin;
```

Indeed we should restrict even more, but I don't remember the exact expression for this.
