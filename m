From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] radian: init at 0.5.11 and provide radianWrapper
Date: Fri, 17 Sep 2021 01:24:00 +0000
Message-ID: <137555.rc710636231@nixpkgs.nixlore.dev>
In-Reply-To: <137555.patch.66e2632a641e@nixpkgs.nixlore.dev>
References: <137555@nixpkgs.nixlore.dev> <137555.patch.66e2632a641e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137555#discussion_r710636231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rchitect/default.nix b/pkgs/development/python-modules/rchitect/default.nix
> @@ -1,34 +1,37 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "ghA7Go1E3TcGqgvY6CVP5UKN1S1GLwy5hmxYPrcoasM=";
> +  src = fetchFromGitHub {
> +    owner = "randy3k";
> +    repo = pname;
> +    rev = "0f3d5a191cca895a1cb9c41f8391520a08e8b9fc";

```suggestion
    rev = "v${version}";
```
