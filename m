From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.trakt: init at 1.0, coqPackages.smtcoq: init at itp22
Date: Sat, 05 Mar 2022 21:50:35 +0000
Message-ID: <162265.rc820151434@nixpkgs.nixlore.dev>
In-Reply-To: <162265.patch.a3e1e9271e0f@nixpkgs.nixlore.dev>
References: <162265@nixpkgs.nixlore.dev> <162265.patch.a3e1e9271e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162265#discussion_r820151434
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cln/default.nix b/pkgs/development/libraries/cln/default.nix
> @@ -1,12 +1,13 @@
> [...]
>    pname = "cln";
>    version = "1.3.6";
>  
> -  src = fetchurl {
> -    url = "${meta.homepage}${pname}-${version}.tar.bz2";
> -    sha256 = "0jlq9l4hphk7qqlgqj9ihjp4m3rwjbhk6q4v00lsbgbri07574pl";
> +  src = fetchgit {
> +    url = "git://www.ginac.de/cln.git";

```suggestion
    url = "https://www.ginac.de/cln.git";
```
`git://` is considered unsafe.
