From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Fri, 26 Nov 2021 12:21:12 +0000
Message-ID: <147036.rc757457919@nixpkgs.nixlore.dev>
In-Reply-To: <147036.patch.625c48898573@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.patch.625c48898573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r757457919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/widlparser/default.nix b/pkgs/development/python-modules/widlparser/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  disabled = pythonOlder "3.7";
> +
> +  #TODO: Figure out why Pypi doesn't host the source package
> +  src = fetchFromGitHub {
> +    owner = "plinss";
> +    repo = "${pname}";
> +    rev = "v${version}";

```suggestion
    repo = pname;
    rev = "v${version}";
```
