From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.xattr: init at 61.60.1
Date: Tue, 06 Jul 2021 00:05:02 +0000
Message-ID: <126079.rc664160905@nixpkgs.nixlore.dev>
In-Reply-To: <126079.patch.8ec25ac58240@nixpkgs.nixlore.dev>
References: <126079@nixpkgs.nixlore.dev> <126079.patch.8ec25ac58240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126079#discussion_r664160905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/xattr/default.nix b/pkgs/os-specific/darwin/xattr/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Display and manipulate extended attributes";
> +    license = [ licenses.psfl licenses.mit ]; # see $doc/share/xattr/OpenSourceLicenses
> +    maintainers = [ maintainers.sternenseemann ];
> +    homepage = "https://opensource.apple.com/source/python_modules/";
> +    platforms = lib.platforms.darwin;

```suggestion
    platforms = platforms.darwin;
```
