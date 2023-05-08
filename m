From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.m3u8: 0.9.0 -> 3.4.0
Date: Mon, 08 May 2023 14:32:38 +0000
Message-ID: <230682.rc1187521603@nixpkgs.nixlore.dev>
In-Reply-To: <230682.patch.c8fed841a9a5@nixpkgs.nixlore.dev>
References: <230682@nixpkgs.nixlore.dev> <230682.patch.c8fed841a9a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230682#discussion_r1187521603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/m3u8/default.nix b/pkgs/development/python-modules/m3u8/default.nix
> @@ -1,32 +1,39 @@
> [...]
> +  nativeCheckInputs = [
> +    bottle
> +    pytestCheckHook
> +  ];
>  
> -  nativeCheckInputs = [ bottle pytestCheckHook ];
> +  disabledTests = [
> +    "test_load_should_create_object_from_uri"

Short comment why those were disabled would be nice
