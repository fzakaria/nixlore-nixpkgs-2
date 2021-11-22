From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:08:23 +0000
Message-ID: <146515.rc754671309@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.fb9ee158db8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754671309
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/stdenv.chapter.md b/doc/stdenv/stdenv.chapter.md
> @@ -717,7 +717,7 @@ If set to `true`, the standard environment will enable debug information in C/C+
>  For example, with GDB, you can add
>  
>  ```
> -set debug-file-directory ~/.nix-profile/lib/debug
> +set debug-file-directory ~/.local/share/nix/profile/lib/debug

```suggestion
set debug-file-directory ~/.local/state/nix/profile/lib/debug
```
