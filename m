From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] infisical: init at 0.3.7
Date: Fri, 14 Apr 2023 23:05:47 +0000
Message-ID: <225258.rc1167325405@nixpkgs.nixlore.dev>
In-Reply-To: <225258.patch.a89ddac47116@nixpkgs.nixlore.dev>
References: <225258@nixpkgs.nixlore.dev> <225258.patch.a89ddac47116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225258#discussion_r1167325405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/infisical/default.nix b/pkgs/development/tools/infisical/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +      inherit sha256;
> +    };
> +
> +    sourceRoot = ".";
> +    installPhase = ''
> +      mkdir -p $out/bin/
> +      mkdir -p $out/share/completions/
> +      mkdir -p $out/share/man/

```suggestion
      mkdir -p $out/bin/ $out/share/completions/ $out/share/man/
```
