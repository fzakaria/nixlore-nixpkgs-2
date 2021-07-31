From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chia-plotter: init
Date: Sat, 31 Jul 2021 19:32:40 +0000
Message-ID: <132215.rc680400196@nixpkgs.nixlore.dev>
In-Reply-To: <132215.patch.a6581d356df2@nixpkgs.nixlore.dev>
References: <132215@nixpkgs.nixlore.dev> <132215.patch.a6581d356df2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132215#discussion_r680400196
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia-plotter/default.nix b/pkgs/applications/blockchains/chia-plotter/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "madMAx43v3r";
> +    repo = "chia-plotter";
> +    rev = "974d6e5f1440f68c48492122ca33828a98864dfc";
> +    sha256 = "0dliswvqmi3wq9w8jp0sb0z74n5k37608sig6r60z206g2bwhjja";
> +    fetchSubmodules = true;
> +    leaveDotGit = false;
> +    deepClone = false;

You can drop these two lines

```suggestion
```
