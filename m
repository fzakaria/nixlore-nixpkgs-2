From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qalculate-qt: init at 4.2.0
Date: Tue, 09 Aug 2022 21:32:45 +0000
Message-ID: <185606.rc941821842@nixpkgs.nixlore.dev>
In-Reply-To: <185606.patch.eeefb876afbc@nixpkgs.nixlore.dev>
References: <185606@nixpkgs.nixlore.dev> <185606.patch.eeefb876afbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185606#discussion_r941821842
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/qalculate-qt/default.nix b/pkgs/applications/science/math/qalculate-qt/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "qalculate-qt";
> +    rev = "v${version}";
> +    sha256 = "sha256-7H1nQLJBiuTj/GwojfOPpRbDseOHvLa94LK+bXvLhws=";
> +  };
> +
> +  nativeBuildInputs = [ qmake intltool pkg-config wrapQtAppsHook ];
> +  buildInputs = [ libqalculate qtbase qttools ];
> +  enableParallelBuilding = true;

```suggestion
```

`enableParallelBuilding` already defaults to true with `qmake`.
