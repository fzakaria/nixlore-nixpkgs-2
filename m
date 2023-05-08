From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctags: fix typo
Date: Mon, 08 May 2023 16:26:58 +0000
Message-ID: <230711.rc1187642085@nixpkgs.nixlore.dev>
In-Reply-To: <230711.patch.c0644db26ec9@nixpkgs.nixlore.dev>
References: <230711@nixpkgs.nixlore.dev> <230711.patch.c0644db26ec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230711#discussion_r1187642085
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ctags/wrapped.nix b/pkgs/development/tools/misc/ctags/wrapped.nix
> @@ -53,7 +53,7 @@ with pkgs.lib;
>      "--regex-PHP=/function[ \\t]+([^ (]*)/\\1/f/"
>    ];
>  
> -  # Javascript: also find unnamed functions and funtions beeing passed within a dict.
> +  # Javascript: also find unnamed functions and functions beeing passed within a dict.

```suggestion
  # Javascript: also find unnamed functions and functions being passed within a dict.
```
