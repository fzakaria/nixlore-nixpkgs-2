From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmltermwidget: 2018-11-24 -> unstable-2022-01-09
Date: Thu, 20 Jul 2023 21:13:42 +0000
Message-ID: <244503.rc1269973532@nixpkgs.nixlore.dev>
In-Reply-To: <244503.patch.e0c84a025640@nixpkgs.nixlore.dev>
References: <244503@nixpkgs.nixlore.dev> <244503.patch.e0c84a025640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244503#discussion_r1269973532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qmltermwidget/default.nix b/pkgs/development/libraries/qmltermwidget/default.nix
> @@ -1,25 +1,45 @@
> [...]
> +  pname = "qmltermwidget";
>  
>    src = fetchFromGitHub {
>      repo = "qmltermwidget";
>      owner = "Swordfish90";
> -    rev = "48274c75660e28d44af7c195e79accdf1bd44963";
> -    sha256 = "028nb1xp84jmakif5mmzx52q3rsjwckw27jdpahyaqw7j7i5znq6";
> +    # rev = "refs/tags/${version}";

```suggestion
```
