From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mrsh: 2020-11-04 -> 2021-01-10
Date: Wed, 03 Mar 2021 12:26:30 +0000
Message-ID: <114839.rc586374737@nixpkgs.nixlore.dev>
In-Reply-To: <114839.patch.106d36c3f1a5@nixpkgs.nixlore.dev>
References: <114839@nixpkgs.nixlore.dev> <114839.patch.106d36c3f1a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114839#discussion_r586374737
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/mrsh/default.nix b/pkgs/shells/mrsh/default.nix
> @@ -1,14 +1,14 @@
>  { lib, stdenv, fetchFromGitHub, meson, ninja, pkg-config, readline }:
>  
>  stdenv.mkDerivation rec {
> -  pname   = "mrsh";
> -  version = "2020-11-04";
> +  pname = "mrsh-unstable";
> +  version = "2021-01-10";

```suggestion
  pname = "mrsh";
  version = "unstable-2021-01-10";
```

There is only one version of mrsh in nixpkgs.
