From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinyin-tool: init at 0.1.3
Date: Sat, 07 Aug 2021 01:37:31 +0000
Message-ID: <132951.rc684566638@nixpkgs.nixlore.dev>
In-Reply-To: <132951.patch.79282b5a99c9@nixpkgs.nixlore.dev>
References: <132951@nixpkgs.nixlore.dev> <132951.patch.79282b5a99c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132951#discussion_r684566638
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/pinyin-tool/default.nix b/pkgs/tools/text/pinyin-tool/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "briankung";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1gwqwxlvdrm4sdyqkvpvvfi6jh6qqn6qybn0z66wm06k62f8zj5b";
> +  };
> +

```suggestion

buildInputs = lib.optionals stdenv.isDarwin [ Security ];

```
