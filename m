From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ovito: 3.0.0 -> 3.3.1
Date: Sun, 01 Nov 2020 19:45:11 +0000
Message-ID: <102250.rc515663389@nixpkgs.nixlore.dev>
In-Reply-To: <102250.patch.574c7d9a1dc7@nixpkgs.nixlore.dev>
References: <102250@nixpkgs.nixlore.dev> <102250.patch.574c7d9a1dc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102250#discussion_r515663389
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ovito/default.nix b/pkgs/development/python-modules/ovito/default.nix
> @@ -1,34 +1,43 @@
> [...]
>  
> -  src = fetchgit {
> -    url = "https://gitlab.com/stuko/ovito";
> -    rev = "a28c28182a879d2a1b511ec56f9845306dd8a4db";
> -    sha256 = "1vqzv3gzwf8r0g05a7fj8hdyvnzq2h3wdfck7j6n1av6rvp7hi5r";
> +  src = fetchFromGitLab {
> +    owner = "stuko";
> +    repo = "${pname}";

but this is minor
```suggestion
    repo = pname;
```
