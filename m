From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddy: init at 1.2.1
Date: Sat, 06 Mar 2021 17:54:30 +0000
Message-ID: <115261.rc588910579@nixpkgs.nixlore.dev>
In-Reply-To: <115261.patch.4f97c542b168@nixpkgs.nixlore.dev>
References: <115261@nixpkgs.nixlore.dev> <115261.patch.4f97c542b168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115261#discussion_r588910579
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/eddy/default.nix b/pkgs/applications/graphics/eddy/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +python37Packages.buildPythonApplication rec {
> +  pname = "eddy";
> +  version = "v1.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "obdasystems";
> +    repo = pname;
> +    rev = version;

```suggestion
    rev = "v${version}";
```
