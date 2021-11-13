From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mailman related updates
Date: Sat, 13 Nov 2021 00:14:36 +0000
Message-ID: <142153.rc748650561@nixpkgs.nixlore.dev>
In-Reply-To: <142153.rc748461382@nixpkgs.nixlore.dev>
References: <142153@nixpkgs.nixlore.dev> <142153.rc748461382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142153#discussion_r748650561
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/falcon/default.nix b/pkgs/development/python-modules/falcon/default.nix
> @@ -27,26 +38,33 @@ buildPythonPackage rec {
> [...]
> -    requests
> -    testtools
> +    rapidjson
> +    ujson
>      websockets
> +    gunicorn
> +    hypercorn
> +    uvicorn

fixed
