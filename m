From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.freebox-api: 0.0.9 -> 0.0.10
Date: Mon, 05 Apr 2021 13:16:44 +0000
Message-ID: <118182.rc607082265@nixpkgs.nixlore.dev>
In-Reply-To: <118182.rc605526575@nixpkgs.nixlore.dev>
References: <118182@nixpkgs.nixlore.dev> <118182.rc605526575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118182#discussion_r607082265
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/freebox-api/default.nix b/pkgs/development/python-modules/freebox-api/default.nix
> @@ -2,29 +2,46 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "0qn7jqfbp850aqgfsxjfv14myi6idz6sf7024p6wpqpa2xk0vfiq";
> +    sha256 = "sha256-yUcHdSHSgWxZl0z7Ue0MestvGhiXkDsxArNoDk0ZkR4=";
>    };
>  
> -  nativeBuildInputs = [ poetry ];
> +  patches = [
> +    (fetchpatch {

Added, thanks.
