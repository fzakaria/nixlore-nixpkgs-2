From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pynacl: 1.3.0 -> 1.4.0
Date: Fri, 16 Oct 2020 05:22:01 +0000
Message-ID: <100646.rc506058175@nixpkgs.nixlore.dev>
In-Reply-To: <100646.rc505985036@nixpkgs.nixlore.dev>
References: <100646@nixpkgs.nixlore.dev> <100646.rc505985036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100646#discussion_r506058175
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynacl/default.nix b/pkgs/development/python-modules/pynacl/default.nix
> @@ -10,12 +10,12 @@
> [...]
> -  version = "1.3.0";
> +  version = "1.4.0";
>  
>    src = fetchPypi {
>      inherit version;
>      pname = "PyNaCl";
> -    sha256 = "0c6100edd16fefd1557da078c7a31e7b7d7a52ce39fdca2bec29d4f7b6e7600c";
> +    sha256 = "01b56hxrbif3hx8l6rwz5kljrgvlbj7shmmd2rjh0hn7974a5sal";

it's the same "sha", just expressed in a different base:
```
$ nix-hash --to-base16 --type sha256 01b56hxrbif3hx8l6rwz5kljrgvlbj7shmmd2rjh0hn7974a5sal
54e9a2c849c742006516ad56a88f5c74bf2ce92c9f67435187c3c5953b346505
```
