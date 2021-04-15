From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add couple python dependencies
Date: Thu, 15 Apr 2021 21:34:27 +0000
Message-ID: <119573.rc614405937@nixpkgs.nixlore.dev>
In-Reply-To: <119573.patch.f4c9dc066f8b@nixpkgs.nixlore.dev>
References: <119573@nixpkgs.nixlore.dev> <119573.patch.f4c9dc066f8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119573#discussion_r614405937
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sparklines/default.nix b/pkgs/development/python-modules/sparklines/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "sparklines";
> +  version = "0.4.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "deeplook";
> +    repo = "sparklines";

More personal taste:

```suggestion
    repo = pname;
```
