From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pngoptimizer: init at 2.7
Date: Fri, 26 Nov 2021 11:30:21 +0000
Message-ID: <147442.rc757429103@nixpkgs.nixlore.dev>
In-Reply-To: <147442.patch.06371f386848@nixpkgs.nixlore.dev>
References: <147442@nixpkgs.nixlore.dev> <147442.patch.06371f386848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147442#discussion_r757429103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pngoptimizer/default.nix b/pkgs/tools/graphics/pngoptimizer/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "pngoptimizer";
> +  version = "2.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "hadrien-psydk";
> +    repo = "pngoptimizer";
> +    # no tag for latest release

```suggestion
    # no tag for latest release https://github.com/hadrien-psydk/pngoptimizer/issues/21
```
