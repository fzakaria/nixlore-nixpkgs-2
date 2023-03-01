From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python-updates - major updates - 2023-02-27
Date: Wed, 01 Mar 2023 23:31:13 +0000
Message-ID: <218614.rc1122421048@nixpkgs.nixlore.dev>
In-Reply-To: <218614@nixpkgs.nixlore.dev>
References: <218614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218614#discussion_r1122421048
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-babel/default.nix b/pkgs/development/python-modules/flask-babel/default.nix
> @@ -32,6 +32,10 @@ buildPythonPackage rec {
>      hash = "sha256-bHsB1f7dbZW4k8JteyZOwVCgWRDZMu21XdMcjM5NYjk=";
>    };
>  
> +  patches = [
> +    ./fix-tests-with-babel-12-2.diff

@SuperSandro2000 You forgot to commit the file.
