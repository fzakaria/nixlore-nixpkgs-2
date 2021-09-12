From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] radian: init at 0.5.11 and provide radianWrapper
Date: Sun, 12 Sep 2021 21:53:23 +0000
Message-ID: <137555.rc706917901@nixpkgs.nixlore.dev>
In-Reply-To: <137555.patch.2981dfe5e2b5@nixpkgs.nixlore.dev>
References: <137555@nixpkgs.nixlore.dev> <137555.patch.2981dfe5e2b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137555#discussion_r706917901
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/wrapper-radian.nix b/pkgs/development/r-modules/wrapper-radian.nix
> @@ -0,0 +1,15 @@
> [...]
> +
> +runCommand "radian-wrapper" {
> +  preferLocalBuild = true;
> +  allowSubstitutes = false;
> +
> +  nativeBuildInputs = [makeWrapper];
> +
> +  buildInputs = [R] ++ recommendedPackages ++ packages;

```suggestion
  nativeBuildInputs = [ makeWrapper ];

  buildInputs = [ R ] ++ recommendedPackages ++ packages;
```
