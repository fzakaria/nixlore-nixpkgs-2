From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add lib.getExe' function
Date: Fri, 04 Aug 2023 13:04:09 +0000
Message-ID: <247115.rc1284397098@nixpkgs.nixlore.dev>
In-Reply-To: <247115.patch.2f90835f2942@nixpkgs.nixlore.dev>
References: <247115@nixpkgs.nixlore.dev> <247115.patch.2f90835f2942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247115#discussion_r1284397098
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -149,4 +148,18 @@ rec {
> [...]
> +
> +     Example:
> +       getExe' pkgs.hello
> +       => "/nix/store/g124820p9hlv4lj8qplzxw1c44dxaw1k-hello-2.12/bin/hello"
> +       getExe' pkgs.mustache-go
> +       => "/nix/store/am9ml4f4ywvivxnkiaqwr0hyxka1xjsf-mustache-go-1.3.0/bin/mustache"
> +  */
> +  getExe' = x:

Alternative name:
```suggestion
  guessExe = x:
```
