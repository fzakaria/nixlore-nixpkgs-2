From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/languages-frameworks/*: add missing languages to code fences
Date: Fri, 19 Mar 2021 19:00:06 +0000
Message-ID: <116257.rc597911722@nixpkgs.nixlore.dev>
In-Reply-To: <116257.rc597909025@nixpkgs.nixlore.dev>
References: <116257@nixpkgs.nixlore.dev> <116257.rc597909025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116257#discussion_r597911722
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -2,9 +2,11 @@
>  
>  To install the rust compiler and cargo put
>  
> -```
> -rustc
> -cargo
> +```nix
> +environment.systemPackages = [

I do not think that was an issue, this is not a valid code either.

If we want to keep it this way, the following segment should be updated as well. Otherwise the instructions tell you to produce
 ```nix
environment.systemPackages = [
	  environment.systemPackages = [
	    rustc
	    cargo
	  ];
];
```
