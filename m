From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add mani cli tool
Date: Sat, 20 Nov 2021 19:41:03 +0000
Message-ID: <146157.rc753707273@nixpkgs.nixlore.dev>
In-Reply-To: <146157.patch.fb2b2f8ab27f@nixpkgs.nixlore.dev>
References: <146157@nixpkgs.nixlore.dev> <146157.patch.fb2b2f8ab27f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146157#discussion_r753707273
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mani/default.nix b/pkgs/development/tools/mani/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +    wrapProgram $out/bin/mani \
> +      --prefix PATH : ${lib.makeBinPath [ git ]}
> +  '';
> +
> +  # Skip tests
> +  # The repo's test folder has a README.md with detailed information. I don't
> +  # know how to wrap the dependancies for these integration tests so skip for now.

```suggestion
  # know how to wrap the dependencies for these integration tests so skip for now.
```
