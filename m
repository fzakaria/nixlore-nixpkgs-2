From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarvim: init 1.3.0
Date: Sun, 24 Sep 2023 19:42:25 +0000
Message-ID: <257063.rc1335235804@nixpkgs.nixlore.dev>
In-Reply-To: <257063.patch.266e0f99a483@nixpkgs.nixlore.dev>
References: <257063@nixpkgs.nixlore.dev> <257063.patch.266e0f99a483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257063#discussion_r1335235804
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunarvim/package.nix b/pkgs/by-name/lu/lunarvim/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  pname = "lunarvim";
> +  version = "1.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "LunarVim";
> +    repo = "LunarVim";
> +    rev = "1.3.0";
> +    sha256 = "sha256-z1Cw3wGpFDmlrAIy7rrjlMtzcW7a6HWSjI+asEDcGPA=";

```suggestion
    hash = "sha256-z1Cw3wGpFDmlrAIy7rrjlMtzcW7a6HWSjI+asEDcGPA=";
```
