From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] todofi.sh: init at 1.0.0
Date: Wed, 14 Apr 2021 19:21:54 +0000
Message-ID: <119334.rc613526397@nixpkgs.nixlore.dev>
In-Reply-To: <119334.patch.599e88c994a0@nixpkgs.nixlore.dev>
References: <119334@nixpkgs.nixlore.dev> <119334.patch.599e88c994a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119334#discussion_r613526397
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/todofi.sh/default.nix b/pkgs/applications/office/todofi.sh/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    gawk
> +    gnugrep
> +    gnused
> +    rofi
> +    todo-txt-cli
> +  ];
> +
> +  fixupPhase = ''

```suggestion
  postFixup = ''
```
