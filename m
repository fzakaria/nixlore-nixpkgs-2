From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.autobahn: 20.12.3 -> 21.3.1
Date: Mon, 19 Apr 2021 02:49:34 +0000
Message-ID: <112318.rc615512504@nixpkgs.nixlore.dev>
In-Reply-To: <112318.patch.29aaa03932e6@nixpkgs.nixlore.dev>
References: <112318@nixpkgs.nixlore.dev> <112318.patch.29aaa03932e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112318#discussion_r615512504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hyperlink/default.nix b/pkgs/development/python-modules/hyperlink/default.nix
> @@ -1,19 +1,26 @@
> [...]
> +, isPy27
> +, idna
> +, typing ? null
> +}:
>  
>  buildPythonPackage rec {
>    pname = "hyperlink";
>    version = "21.0.0";

I think this already got updated. Can you please change the commit to ``cleanups, add homepage``?
