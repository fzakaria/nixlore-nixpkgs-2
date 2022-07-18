From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfido2: 1.10.0 -> 1.11.0 and refactor to enable NFC support via pcsc
Date: Mon, 18 Jul 2022 06:43:24 +0000
Message-ID: <179472.rc923011947@nixpkgs.nixlore.dev>
In-Reply-To: <179472.patch.aa5659c1a773@nixpkgs.nixlore.dev>
References: <179472@nixpkgs.nixlore.dev> <179472.patch.aa5659c1a773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179472#discussion_r923011947
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-dbusmock/default.nix b/pkgs/development/python-modules/python-dbusmock/default.nix
> @@ -1,15 +1,21 @@
> [...]
> +in buildPythonPackage rec {
>    pname = "python-dbusmock";
>    version = "0.26.1";
>  
>    src = fetchFromGitHub {
>      owner = "martinpitt";
> -    repo = pname;
> +    repo = "python-dbusmock";

Is this intended?
