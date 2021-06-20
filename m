From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipbuzz: init at 2.0.0
Date: Sun, 20 Jun 2021 19:58:14 +0000
Message-ID: <127536.rc654981727@nixpkgs.nixlore.dev>
In-Reply-To: <127536.patch.ad0d8bbe7784@nixpkgs.nixlore.dev>
References: <127536@nixpkgs.nixlore.dev> <127536.patch.ad0d8bbe7784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127536#discussion_r654981727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/clipbuzz/default.nix b/pkgs/tools/misc/clipbuzz/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = version;
> +    sha256 = "1qn98bwp7v7blw4v0g4pckgxrky5ggvq9m0kck2kqw8jg9jc15jp";
> +  };
> +
> +  nativeBuildInputs = [ zig ];
> +  buildInputs = [ libX11 libXfixes ];
> +
> +  preBuild = "export HOME=$TMPDIR";

```suggestion
  preBuild = ''
    export HOME=$TMPDIR
  '';
```
