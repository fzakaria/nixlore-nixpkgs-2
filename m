From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] added epub2txt2
Date: Mon, 22 May 2023 08:15:16 +0000
Message-ID: <233342.rc1200128995@nixpkgs.nixlore.dev>
In-Reply-To: <233342.patch.f1af5ee2675d@nixpkgs.nixlore.dev>
References: <233342@nixpkgs.nixlore.dev> <233342.patch.f1af5ee2675d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233342#discussion_r1200128995
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/epub2txt2/default.nix b/pkgs/tools/text/epub2txt2/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kevinboone";
> +    repo = pname;
> +    rev = "6fd1a332a69b5c1757e3f4d6c27b86920e68a2f8";
> +    sha256 = "sha256-spjD/PsJvar3/fA8CsBcq0aaA+2u3VqHqaKoBClsyGM=";
> +  };
> +
> +  installFlags = [ "DESTDIR=$(out)" "PREFIX=" ];

See https://github.com/NixOS/nixpkgs/issues/65718
