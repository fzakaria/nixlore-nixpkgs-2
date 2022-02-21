From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pridecat: init at unstable-2020-06-19
Date: Mon, 21 Feb 2022 02:46:28 +0000
Message-ID: <161140.rc810742508@nixpkgs.nixlore.dev>
In-Reply-To: <161140.patch.3e3d28cc36e3@nixpkgs.nixlore.dev>
References: <161140@nixpkgs.nixlore.dev> <161140.patch.3e3d28cc36e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161140#discussion_r810742508
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pridecat/default.nix b/pkgs/tools/misc/pridecat/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    url = "https://github.com/lunasorcery/pridecat.git";
> +    rev = commit;
> +    sha256 = "0gy6rsjz1qnf45262w7j5fbf5p232mzmwx9hhxbm3xi1pdnqn89z";
> +  };
> +  patches = [ ./fix_install.patch ];
> +
> +  meta = with lib; {
> +    description = "";

```suggestion
    description = "Cat but more colorful";
```
