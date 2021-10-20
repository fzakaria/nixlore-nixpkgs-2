From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dash: 1.21.0 -> 2.0.0
Date: Wed, 20 Oct 2021 11:18:57 +0000
Message-ID: <142324.rc732670856@nixpkgs.nixlore.dev>
In-Reply-To: <142324.rc732654641@nixpkgs.nixlore.dev>
References: <142324@nixpkgs.nixlore.dev> <142324.rc732654641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142324#discussion_r732670856
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
> @@ -12,43 +12,40 @@
> [...]
> -    dash-renderer
>      dash-html-components
>      dash-table
>    ];
>  
>    checkInputs = [
> +    pytestCheckHook
>      pytest

Test will not run without `pytestCheckHook` but removed `pytest` as dependency since it is contained in `pytestCheckHook`
