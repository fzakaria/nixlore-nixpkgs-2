From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycmarkgfm: init at v1.0.1
Date: Mon, 26 Oct 2020 10:42:20 +0000
Message-ID: <101672.rc511866267@nixpkgs.nixlore.dev>
In-Reply-To: <101672.patch.944e59be778b@nixpkgs.nixlore.dev>
References: <101672@nixpkgs.nixlore.dev> <101672.patch.944e59be778b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101672#discussion_r511866267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycmarkgfm/default.nix b/pkgs/development/python-modules/pycmarkgfm/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  checkPhase = ''
> +    pytest
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/zopieux/pycmarkgfm";
> +    description = "Bindings to GitHub's Flavored Markdown (cmark-gfm), with enhanced support for task lists";
> +    license = licenses.gpl3Plus;

```suggestion
    license = licenses.gpl3Plus;
    platforms = platforms.all;
```

I am not sure if this is needed here. My current rule is: everyhwhere except Rust and Go.
