From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smlfmt: init at 1.0.0
Date: Fri, 13 Jan 2023 11:12:54 +0000
Message-ID: <210163.rc1069264437@nixpkgs.nixlore.dev>
In-Reply-To: <210163.patch.04bbb6fb78fb@nixpkgs.nixlore.dev>
References: <210163@nixpkgs.nixlore.dev> <210163.patch.04bbb6fb78fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210163#discussion_r1069264437
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/smlfmt/default.nix b/pkgs/development/tools/smlfmt/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    owner = "shwestrick";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-7CTfMiEvuOena5SOE0qKpFPq6ARxmkE6d+loznZNbC0=";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ mlton ];

I think it only needs mlton
```suggestion
  nativeBuildInputs = [ mlton ];
```
