From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.certbot: 1.12.0 -> 1.13.0
Date: Fri, 02 Apr 2021 21:50:55 +0000
Message-ID: <117734.rc606437823@nixpkgs.nixlore.dev>
In-Reply-To: <117734.patch.d869ed778e9a@nixpkgs.nixlore.dev>
References: <117734@nixpkgs.nixlore.dev> <117734.patch.d869ed778e9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117734#discussion_r606437823
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/acme/default.nix b/pkgs/development/python-modules/acme/default.nix
> @@ -21,7 +21,7 @@ buildPythonPackage rec {
>  
>    propagatedBuildInputs = [
>      cryptography pyasn1 pyopenssl pyRFC3339 pytz requests requests-toolbelt six
> -    werkzeug mock ndg-httpsclient josepy
> +    werkzeug ndg-httpsclient josepy

This change should be in a different commit.
