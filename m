From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2023-07-18
Date: Wed, 19 Jul 2023 17:44:23 +0000
Message-ID: <244135.rc1268435113@nixpkgs.nixlore.dev>
In-Reply-To: <244135.rc1268092218@nixpkgs.nixlore.dev>
References: <244135@nixpkgs.nixlore.dev> <244135.rc1268092218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244135#discussion_r1268435113
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonschema-spec/default.nix b/pkgs/development/python-modules/jsonschema-spec/default.nix
> @@ -35,11 +46,12 @@ buildPythonPackage rec {
> [...]
>      referencing
> -    typing-extensions
> +    requests
>    ];
>  
>    nativeCheckInputs = [
>      pytestCheckHook
> +    responses

oh lol
