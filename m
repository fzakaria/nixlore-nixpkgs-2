From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] copier: init at 7.0.1
Date: Sat, 13 Nov 2021 00:16:23 +0000
Message-ID: <145528.rc748650984@nixpkgs.nixlore.dev>
In-Reply-To: <145528.patch.d990057380fa@nixpkgs.nixlore.dev>
References: <145528@nixpkgs.nixlore.dev> <145528.patch.d990057380fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145528#discussion_r748650984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/copier/default.nix b/pkgs/tools/misc/copier/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    owner = "copier-org";
> +    repo = "copier";
> +    rev = "9f05fdf77d725933be3f779f1c3215467851f92a";
> +    sha256 = "sha256-uUM9Zzh2uOEqcwZxubjj4PawHmqZhQDFe7aVQKe6lM8=";
> +  };
> +
> +  postPatch = ''
> +    ${gnused}/bin/sed -e '/packaging/d' -i pyproject.toml

```suggestion
    sed -e '/packaging/d' -i pyproject.toml
```
