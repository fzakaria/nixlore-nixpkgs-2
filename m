From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.srsly: 2.3.2 -> 2.4.0
Date: Mon, 01 Feb 2021 13:58:28 +0000
Message-ID: <111566.rc567844483@nixpkgs.nixlore.dev>
In-Reply-To: <111566.patch.1ff2a485d3b0@nixpkgs.nixlore.dev>
References: <111566@nixpkgs.nixlore.dev> <111566.patch.1ff2a485d3b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111566#discussion_r567844483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/srsly/default.nix b/pkgs/development/python-modules/srsly/default.nix
> @@ -12,17 +13,19 @@
> [...]
>  
>    nativeBuildInputs = [ cython ];
>  
> +  propagatedBuildInputs = [ catalogue ];
> +
>    checkInputs = [
>      mock
>      numpy

Can you check if the tests are working now? Otherwise we might want to remove the checkInputs.
