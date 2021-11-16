From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 010-editor: init at 12.0.1
Date: Tue, 16 Nov 2021 18:48:04 +0000
Message-ID: <145896.rc750566363@nixpkgs.nixlore.dev>
In-Reply-To: <145896.patch.a7db7804185e@nixpkgs.nixlore.dev>
References: <145896@nixpkgs.nixlore.dev> <145896.patch.a7db7804185e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145896#discussion_r750566363
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/010-editor/default.nix b/pkgs/applications/editors/010-editor/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    freetype
> +    fontconfig
> +    libxkbcommon
> +    cups
> +  ];
> +
> +  # Archive does not have a subdirectory
> +  setSourceRoot = "sourceRoot=`pwd`";

```suggestion
  setSourceRoot = "sourceRoot=$PWD";
```

```suggestion
  setSourceRoot = "sourceRoot=$(pwd)";
```

Either is fine but we don't want to use deprecated back ticks
