From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imaginer: init at 0.1.3
Date: Fri, 05 May 2023 18:07:22 +0000
Message-ID: <230079.rc1186373359@nixpkgs.nixlore.dev>
In-Reply-To: <230079.patch.aa2b299af691@nixpkgs.nixlore.dev>
References: <230079@nixpkgs.nixlore.dev> <230079.patch.aa2b299af691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230079#discussion_r1186373359
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/imaginer/default.nix b/pkgs/applications/misc/imaginer/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +python3Packages.buildPythonApplication rec {
> +  pname = "imaginer";
> +  version = "0.1.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "ImaginerApp";
> +    repo = "Imaginer";
> +    rev = "v0.1.3";

```suggestion
    rev = "v${version}";
```
