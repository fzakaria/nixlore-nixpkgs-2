From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kimg: init at 0.3.0
Date: Fri, 21 Aug 2020 15:40:32 +0000
Message-ID: <95890.rc474777442@nixpkgs.nixlore.dev>
In-Reply-To: <95890.patch.a105fd3820f7@nixpkgs.nixlore.dev>
References: <95890@nixpkgs.nixlore.dev> <95890.patch.a105fd3820f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95890#discussion_r474777442
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4828,6 +4828,8 @@ in
>  
>    kippo = callPackage ../servers/kippo { };
>  
> +  kimg = callPackage ../development/tools/misc/kimg { };

```suggestion
  kimg = callPackage ../development/tools/misc/kimg {
    asciidoc = asciidoc-full;
  };
```

Also, I am wondering, with `kcc` having a prefix whether it makes more sense to name this `knightos-kimg`, that would make all KnightOS-related derivations easier to find, since they have the same prefix?
