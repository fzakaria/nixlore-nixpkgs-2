From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qosmic: init at 1.6.0
Date: Mon, 17 Aug 2020 06:43:03 +0000
Message-ID: <95574.rc471261155@nixpkgs.nixlore.dev>
In-Reply-To: <95574.rc471149533@nixpkgs.nixlore.dev>
References: <95574@nixpkgs.nixlore.dev> <95574.rc471149533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95574#discussion_r471261155
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/qosmic/default.nix b/pkgs/applications/graphics/qosmic/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "13nw1mkdib14430r21mj352v62vi546vf184vyhxm7yjjygyra1w";
> +  };
> +
> +  patches = [
> +    # Use pkg-config to correctly locate library paths
> +    # (written while creating this derivation)
> +    ./0000-use-pkg-config.patch

Ahh, great!
