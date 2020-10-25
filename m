From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: standardize description
Date: Sun, 25 Oct 2020 10:54:17 +0000
Message-ID: <101634.rc511580037@nixpkgs.nixlore.dev>
In-Reply-To: <101634.patch.b6b2b2f864b3@nixpkgs.nixlore.dev>
References: <101634@nixpkgs.nixlore.dev> <101634.patch.b6b2b2f864b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101634#discussion_r511580037
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/aflplusplus/default.nix b/pkgs/tools/security/aflplusplus/default.nix
> @@ -123,9 +123,9 @@ let
>      };
>  
>      meta = {
> -      description = ''
> -        AFL++ is a heavily enhanced version of AFL, incorporating many features and
> -        improvements from the community.
> +      description = "

```suggestion
      description = ''
```

This is a syntax error.
