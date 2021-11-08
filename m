From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-httpauth: 4.4.0 -> 4.5.0
Date: Mon, 08 Nov 2021 12:36:42 +0000
Message-ID: <145054.rc744683087@nixpkgs.nixlore.dev>
In-Reply-To: <145054.patch.548d58d7a0f2@nixpkgs.nixlore.dev>
References: <145054@nixpkgs.nixlore.dev> <145054.patch.548d58d7a0f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145054#discussion_r744683087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-httpauth/default.nix b/pkgs/development/python-modules/flask-httpauth/default.nix
> @@ -1,16 +1,19 @@
> [...]
>  
>  buildPythonPackage rec {
> -  pname = "Flask-HTTPAuth";
> -  version = "4.4.0";
> +  pname = "flask-httpauth";
> +  version = "4.5.0";
>  
>    disabled = !isPy3k;

Please use pythonOlder.
