From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-valgrind: upgrade to 2.0.0; shellhub-agent: upgrade to 0.6.0
Date: Mon, 22 Mar 2021 21:46:22 +0000
Message-ID: <117249.rc599096824@nixpkgs.nixlore.dev>
In-Reply-To: <117249.patch.e6bab7c0dc8a@nixpkgs.nixlore.dev>
References: <117249@nixpkgs.nixlore.dev> <117249.patch.e6bab7c0dc8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117249#discussion_r599096824
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-valgrind/default.nix b/pkgs/development/tools/rust/cargo-valgrind/default.nix
> @@ -8,18 +8,16 @@
> [...]
> -    # https://github.com/jfrimmel/cargo-valgrind/issues/33
> -    rev = "d47dd810e3971d676cde5757df8b2e05ed563e41";
> +    rev = version;
>      sha256 = "163ch5bpwny1di758rpfib1ddqclxm48j0lmmv741ji3l4nqid32";
>    };
>  
> -  cargoSha256 = "008s1y3pkn8613kp1gqf494fs93ix0nrwhrkqi5q9bim2mixgccb";
> +  cargoSha256 = "sha256-nFc5xqYZ4Jb/0NIuhUbkvs+p+l5OScKwJVewwZF+ff0=";

```suggestion
  cargoSha256 = "09mhdi12wgg7s4wdnn0vfxhj7hwj5hjrq32mjgjr2hwm6yzhkzr2";
```
