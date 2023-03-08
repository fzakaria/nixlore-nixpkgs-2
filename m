From: "Trundle" <Trundle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.squarify: init at 0.4.3
Date: Wed, 08 Mar 2023 07:38:12 +0000
Message-ID: <219899.rc1129064305@nixpkgs.nixlore.dev>
In-Reply-To: <219899.patch.3a38710c9211@nixpkgs.nixlore.dev>
References: <219899@nixpkgs.nixlore.dev> <219899.patch.3a38710c9211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219899#discussion_r1129064305
X-GitHub-Login: Trundle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/squarify/default.nix b/pkgs/development/python-modules/squarify/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "squarify";
> +  version = "0.4.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "laserson";
> +    repo = pname;
> +    rev = "v${version}";

```suggestion
    rev = "refs/tags/v${version}";
```
