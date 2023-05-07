From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.authcaptureproxy: 1.1.4 -> 1.1.5
Date: Sun, 07 May 2023 17:56:08 +0000
Message-ID: <230487.rc1186891513@nixpkgs.nixlore.dev>
In-Reply-To: <230487.patch.43fcb9de3673@nixpkgs.nixlore.dev>
References: <230487@nixpkgs.nixlore.dev> <230487.patch.43fcb9de3673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230487#discussion_r1186891513
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authcaptureproxy/default.nix b/pkgs/development/python-modules/authcaptureproxy/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "authcaptureproxy";
> -  version = "1.1.4";
> +  version = "1.1.5";
>    format = "pyproject";
>  
>    src = fetchFromGitHub {

Shouldn't the hash change?
