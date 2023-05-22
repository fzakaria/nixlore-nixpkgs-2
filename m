From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fermyon-spin: init at 1.2.1
Date: Mon, 22 May 2023 21:19:45 +0000
Message-ID: <230900.rc1201125931@nixpkgs.nixlore.dev>
In-Reply-To: <230900.patch.4e55ebd4e564@nixpkgs.nixlore.dev>
References: <230900@nixpkgs.nixlore.dev> <230900.patch.4e55ebd4e564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230900#discussion_r1201125931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fermyon-spin/default.nix b/pkgs/development/tools/fermyon-spin/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +  ];
> +
> +  buildInputs = [
> +    zlib
> +    glib

```suggestion
    gcc-unwrapped.lib
    zlib
```
