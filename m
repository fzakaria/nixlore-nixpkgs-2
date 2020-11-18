From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmark-gfm: init at 0.29.0.gfm.0
Date: Wed, 18 Nov 2020 03:29:06 +0000
Message-ID: <103809.rc525733230@nixpkgs.nixlore.dev>
In-Reply-To: <103809.patch.b20fa360b0b6@nixpkgs.nixlore.dev>
References: <103809@nixpkgs.nixlore.dev> <103809.patch.b20fa360b0b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103809#discussion_r525733230
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cmark-gfm/default.nix b/pkgs/development/libraries/cmark-gfm/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "GitHub's fork of cmark, a CommonMark parsing and rendering library and program in C";
> +    homepage = "https://github.com/github/cmark-gfm";
> +    maintainers = [ maintainers.cyplo ];

```suggestion
    maintainers = with maintainers; [ cyplo ];
```
