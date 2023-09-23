From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: enable path guiding support; openpgl: init at 0.5.0
Date: Sat, 23 Sep 2023 04:18:32 +0000
Message-ID: <256760.rc1334917562@nixpkgs.nixlore.dev>
In-Reply-To: <256760@nixpkgs.nixlore.dev>
References: <256760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256760#discussion_r1334917562
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openpgl/default.nix b/pkgs/development/libraries/openpgl/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +, stdenv
> +, tbb_2021_8
> +}:
> +
> +let
> +  tbb = tbb_2021_8;
> +in
> +

```suggestion
```
