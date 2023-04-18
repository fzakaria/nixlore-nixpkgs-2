From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trurl: 0.4 -> 0.6, add manpage, add passthru.tests.version
Date: Tue, 18 Apr 2023 12:37:08 +0000
Message-ID: <226699.rc1169971600@nixpkgs.nixlore.dev>
In-Reply-To: <226699.patch.215801b5f4f8@nixpkgs.nixlore.dev>
References: <226699@nixpkgs.nixlore.dev> <226699.patch.215801b5f4f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226699#discussion_r1169971600
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/trurl/default.nix b/pkgs/tools/networking/trurl/default.nix
> @@ -1,25 +1,35 @@
> [...]
> +  version = "0.5";
>  
>    src = fetchFromGitHub {
>      owner = "curl";
>      repo = pname;
>      rev = "${pname}-${version}";
> -    sha256 = "sha256-f9z0gPtHcn3iWFA6MT6ngok0nXBcd6zJ8Tjnb5Lzf6c=";
> +    sha256 = "sha256-ho/XEuLQoUPTQNUZpen7WdJf0Iz0RXHrh+VbbrS8c9c=";

```suggestion
    hash = "sha256-ho/XEuLQoUPTQNUZpen7WdJf0Iz0RXHrh+VbbrS8c9c=";
```

We can use `hash` here since the SRI hash already specifies the algorithm.
