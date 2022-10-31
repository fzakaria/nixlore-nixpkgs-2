From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunspell-dict-tok: init at 20220829
Date: Mon, 31 Oct 2022 19:56:03 +0000
Message-ID: <194339.rc1009806358@nixpkgs.nixlore.dev>
In-Reply-To: <194339.patch.4add2dd5c64f@nixpkgs.nixlore.dev>
References: <194339@nixpkgs.nixlore.dev> <194339.patch.4add2dd5c64f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194339#discussion_r1009806358
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
> @@ -856,4 +856,28 @@ rec {
> [...]
> +  tok = mkDict rec {
> +    pname = "hunspell-dict-tok";
> +    version = "20220829";
> +    dictFileName = "tok";
> +    readmeFile = "README.en.adoc";
> +
> +    src = fetchzip {
> +      url = "https://github.com/somasis/${pname}/releases/download/${version}/${pname}-${version}.tar.gz";

```suggestion
      url = "https://github.com/somasis/hunspell-dict-tok/releases/download/${version}/hunspell-dict-tok-${version}.tar.gz";
```
