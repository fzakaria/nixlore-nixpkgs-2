From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Tue, 13 Dec 2022 11:09:16 +0000
Message-ID: <205190.rc1047007196@nixpkgs.nixlore.dev>
In-Reply-To: <205190.rc1047003398@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.rc1047003398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1047007196
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path.md b/lib/path.md
> @@ -0,0 +1,196 @@
> [...]
> +- `path + ("/" + string)` returns the path to the `string` subdirectory in `path`.
> +  - If `string` contains no `/` characters, then `dirOf (path + ("/" + string)) == path`.
> +  - If `string` contains no `/` characters, then `baseNameOf (path + ("/" + string)) == string`.
> +- `path1 == path2` returns `true` only if `path1` points to the same filesystem path as `path2`.
> +
> +Notably we do not make the assumption that we can turn paths into strings using `toString path`.
> +
> +## Design decisions

This is not part of the manual, it just accompanies the code.
