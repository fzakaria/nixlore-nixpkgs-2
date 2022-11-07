From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_5: 5.2.0 -> 5.3.2
Date: Mon, 07 Nov 2022 20:06:10 +0000
Message-ID: <200033.rc1015849572@nixpkgs.nixlore.dev>
In-Reply-To: <200033.patch.9a82a9b52489@nixpkgs.nixlore.dev>
References: <200033@nixpkgs.nixlore.dev> <200033.patch.9a82a9b52489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200033#discussion_r1015849572
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -369,13 +369,13 @@ let
> [...]
>        else
>          if stdenv.isDarwin then
>            # FIXME: this checksum is currently wrong, since the tensorflow dependency fetch is broken on darwin
> -          "sha256-j2k9Q+k41nq5nP1VjjkkNjXRov1uAda4RCMDMAthjr0="
> +          lib.fakeHash
>          else
> -          "sha256-zH3xNFEU2JR0Ww8bpD4mCiorGtao0WVPP4vklVMgS4A=";
> +          "sha256-3nAjP6WH6xhvVyA6ZGZ6ZpsTTUCQohNIiQhVn1eWpr8=";

```suggestion
          "sha256-FKz6SRmS5E/BJ1WqIjRiVKGfgedmRG6ip/eAmn6LdcQ=";
```
ofborg value
