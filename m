From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Mon, 19 Apr 2021 03:10:49 +0000
Message-ID: <119719.rc615517537@nixpkgs.nixlore.dev>
In-Reply-To: <119719@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r615517537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ccnet/default.nix b/pkgs/tools/networking/ccnet/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "haiwen";
> +    repo = "ccnet";
> +    rev = "v6.1.8";
> +    sha256 = "1zhin6iccy251ciqsk82ly25hg10iahc8jf6z50nkfsxa016ccqn";
> +  };
> +
> +  nativeBuildInputs =
> +    [ pkg-config which autoreconfHook vala python3 libsearpc ];

```suggestion
  nativeBuildInputs = [ pkg-config which autoreconfHook vala python3 libsearpc ];
```
