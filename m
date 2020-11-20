From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-sam-cli: 1.6.2 -> 1.11.0
Date: Fri, 20 Nov 2020 17:47:19 +0000
Message-ID: <104383.rc527865611@nixpkgs.nixlore.dev>
In-Reply-To: <104383.patch.65c41ff9fa58@nixpkgs.nixlore.dev>
References: <104383@nixpkgs.nixlore.dev> <104383.patch.65c41ff9fa58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104383#discussion_r527865611
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-sam-translator/default.nix b/pkgs/development/python-modules/aws-sam-translator/default.nix
> @@ -10,11 +10,11 @@
> [...]
>    pname = "aws-sam-translator";
> -  version = "1.27.0";
> +  version = "1.30.1";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "0m24cdiry8p74s5ysyriy6wks4ic8782sf21q4yvlwfn9hpi4n1j";
> +    sha256 = "0d9ppd94x2kw404m49ajswmmxgdngbs4p5ajyrdvnlivfzqbv7dx";

this should be a separate commit
