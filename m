From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.django-mailman3: 1.3.8 -> 1.3.9
Date: Sat, 10 Dec 2022 02:08:31 +0000
Message-ID: <197271.rc1044947301@nixpkgs.nixlore.dev>
In-Reply-To: <197271.patch.09c1d7f45912@nixpkgs.nixlore.dev>
References: <197271@nixpkgs.nixlore.dev> <197271.patch.09c1d7f45912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197271#discussion_r1044947301
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-mailman3/default.nix b/pkgs/development/python-modules/django-mailman3/default.nix
> @@ -4,11 +4,11 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "6ea8c24c13e7afe744f18e18e4d19d0e74223e0d9bd5d782deea85dcb865feb7";
> +    sha256 = "sha256-C3ZyiQZ50JFg2e+HS0oIJFK+dV8TcDYehVh875zBRFU=";
>    };
>  
>    propagatedBuildInputs = [

This release switched to pytest
