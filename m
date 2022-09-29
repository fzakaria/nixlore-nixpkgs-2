From: "dmivankov" <dmivankov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bazel: 5.2.0 -> 5.3.1
Date: Thu, 29 Sep 2022 23:15:01 +0000
Message-ID: <192089.rc984089030@nixpkgs.nixlore.dev>
In-Reply-To: <192089.patch.1b0ef127d0a0@nixpkgs.nixlore.dev>
References: <192089@nixpkgs.nixlore.dev> <192089.patch.1b0ef127d0a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192089#discussion_r984089030
X-GitHub-Login: dmivankov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -369,13 +369,13 @@ let
> [...]
>        sha256 = if cudaSupport then
> -        "sha256-KtVReqHL3zxE8TPrqIerSOt59Mgke/ftoFZKMzgX/u8="
> +        "sha256-KtVReqHL3zxE8TPrqIerSOt59Mgke/ftoFZKMzgX/u1="
>        else
>          if stdenv.isDarwin then
>            # FIXME: this checksum is currently wrong, since the tensorflow dependency fetch is broken on darwin
> -          "sha256-j2k9Q+k41nq5nP1VjjkkNjXRov1uAda4RCMDMAthjr0="
> +          "sha256-j2k9Q+k41nq5nP1VjjkkNjXRov1uAda4RCMDMAthjr1="

```suggestion
          "sha256-j2k9Q+k41nq5nP1VjjkkNjXRov1uAda4RCMDMAthjr0="
```
