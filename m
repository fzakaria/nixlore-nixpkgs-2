From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] btnx: init at 2019-07-11
Date: Sun, 17 Jan 2021 08:41:50 +0000
Message-ID: <109554.rc559098332@nixpkgs.nixlore.dev>
In-Reply-To: <109554.patch.8c50c1ed1a65@nixpkgs.nixlore.dev>
References: <109554@nixpkgs.nixlore.dev> <109554.patch.8c50c1ed1a65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109554#discussion_r559098332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/btnx-config/default.nix b/pkgs/applications/misc/btnx-config/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    version = "2019-07-11";
> +    src = fetchFromGitHub {
> +      owner = "cdobrich";
> +      repo = pname;
> +      rev = "ef3f5b9aca798213427831a94ed64ed652438470";
> +      sha256 = "1a6sl6d403bd049ds1i0hbkc0q6lh34a0hk2i3ms1jcyazca284r";
> +    };
> +    nativeBuildInputs = [ pkgconfig ];

```suggestion
    nativeBuildInputs = [ pkg-config ];
```
