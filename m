From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-valgrind: init at 1.3.0
Date: Mon, 04 Jan 2021 13:26:38 +0000
Message-ID: <108388.rc551315267@nixpkgs.nixlore.dev>
In-Reply-To: <108388.patch.31ac63f55eff@nixpkgs.nixlore.dev>
References: <108388@nixpkgs.nixlore.dev> <108388.patch.31ac63f55eff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108388#discussion_r551315267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-valgrind/default.nix b/pkgs/development/tools/rust/cargo-valgrind/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jfrimmel";
> +    repo = "cargo-valgrind";
> +
> +    # repo lacks the 1.3.0 tag
> +    # https://github.com/jfrimmel/cargo-valgrind/issues/33
> +    rev = "d47dd810e3971d676cde5757df8b2e05ed563e41";
> +

```suggestion
    # repo lacks the 1.3.0 tag
    # https://github.com/jfrimmel/cargo-valgrind/issues/33
    rev = "d47dd810e3971d676cde5757df8b2e05ed563e41";
```
