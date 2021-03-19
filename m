From: "anna328p" <anna328p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpt2tc: init at 2020-12-30
Date: Fri, 19 Mar 2021 23:29:59 +0000
Message-ID: <116287.rc598021284@nixpkgs.nixlore.dev>
In-Reply-To: <116287.rc597992332@nixpkgs.nixlore.dev>
References: <116287@nixpkgs.nixlore.dev> <116287.rc597992332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116287#discussion_r598021284
X-GitHub-Login: anna328p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gpt2tc/default.nix b/pkgs/tools/text/gpt2tc/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    ./0002-fix-download-url.patch
> +  ];
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  buildInputs = [
> +    (python3.withPackages (p: with p; [ numpy tensorflow ]))
> +  ];

The program seems to be automatically getting wrapped (the shebang gets modified)?
