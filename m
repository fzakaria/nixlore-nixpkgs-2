From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pferd: 3.4.3 -> 3.5.0
Date: Thu, 14 Sep 2023 00:07:44 +0000
Message-ID: <255034.rc1325190972@nixpkgs.nixlore.dev>
In-Reply-To: <255034.patch.3da98e6c45ca@nixpkgs.nixlore.dev>
References: <255034@nixpkgs.nixlore.dev> <255034.patch.3da98e6c45ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255034#discussion_r1325190972
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pferd/default.nix b/pkgs/tools/misc/pferd/default.nix
> @@ -5,14 +5,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "Garmelon";
>      repo = "PFERD";
> -    rev = "refs/tags/v${version}";
> -    sha256 = "sha256-m9u4CLvyF2n61JQyxEKlVzWZCUhzVEVqpSZMNDZXCAo=";
> +    rev = "v${version}";
> +    sha256 = "1mi3ql6ryfgg31airq3kgz5a5lbprszddm0gggkrkwiz2cljlqw8";

Please use an SRI hash.
```suggestion
    hash = "1mi3ql6ryfgg31airq3kgz5a5lbprszddm0gggkrkwiz2cljlqw8";
```
