From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.apache-beam: 2.37.0 -> 2.38.0
Date: Thu, 21 Apr 2022 14:55:28 +0000
Message-ID: <169583.rc855280162@nixpkgs.nixlore.dev>
In-Reply-To: <169583.patch.8295640fed83@nixpkgs.nixlore.dev>
References: <169583@nixpkgs.nixlore.dev> <169583.patch.8295640fed83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169583#discussion_r855280162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apache-beam/default.nix b/pkgs/development/python-modules/apache-beam/default.nix
> @@ -41,14 +41,14 @@
> [...]
>    disabled = pythonAtLeast "3.10";
>  
>    src = fetchFromGitHub {
>      owner = "apache";
>      repo = "beam";
> -    rev = "v${version}";
> -    sha256 = "sha256-FmfTxRLqXUHhhAZIxCRx2+phX0bmU5rIHaftBU4yBJY=";
> +    rev = "refs/tags/v${version}";

```suggestion
    rev = "v${version}";
```
