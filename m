From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: 120 -> unstable-2020-12-27
Date: Mon, 18 Jan 2021 12:53:12 +0000
Message-ID: <98011.rc559546306@nixpkgs.nixlore.dev>
In-Reply-To: <98011.patch.e0b02ce141b3@nixpkgs.nixlore.dev>
References: <98011@nixpkgs.nixlore.dev> <98011.patch.e0b02ce141b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98011#discussion_r559546306
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/acme/default.nix b/pkgs/development/compilers/acme/default.nix
> @@ -2,12 +2,12 @@
> [...]
> -  version = "120";
> +  version = "unstable-2020-08-26";
>  
>    src = fetchsvn {
>      url = "svn://svn.code.sf.net/p/acme-crossass/code-0/trunk";
> -    rev = version;
> -    sha256 = "0w17b8f8bis22m6l5bg8qg8nniy20f8yg2xmzjipblmc39vpv6s2";
> +    rev = "295";

```suggestion
    rev = version;
```
