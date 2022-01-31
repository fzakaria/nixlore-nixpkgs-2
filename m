From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seafile: add optional seafdav service
Date: Mon, 31 Jan 2022 03:45:31 +0000
Message-ID: <152069.rc795324284@nixpkgs.nixlore.dev>
In-Reply-To: <152069.patch.929f49904548@nixpkgs.nixlore.dev>
References: <152069@nixpkgs.nixlore.dev> <152069.patch.929f49904548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152069#discussion_r795324284
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafdav/default.nix b/pkgs/servers/seafdav/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "seafdav";
> +    rev = "0f178088879a8d03c22d9a6b55e7e7ddc39a0c0c"; # using a fixed revision because upstream may re-tag releases :/
> +    sha256 = "1gpvmfamjbw90gh9njgmba58qnzxji1w1sra46spnhi9k778mds3";
> +  };
> +
> +  doCheck = false; # disabled because it requires a ccnet environment
> +
> +  nativeBuildInputs = [ makeWrapper ];

```suggestion
```
