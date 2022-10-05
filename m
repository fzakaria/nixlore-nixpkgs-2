From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_or-tools:_9.1_=E2=86=92_9.4?=
Date: Wed, 05 Oct 2022 10:51:48 +0000
Message-ID: <194337.rc987788291@nixpkgs.nixlore.dev>
In-Reply-To: <194337.patch.503864768b60@nixpkgs.nixlore.dev>
References: <194337@nixpkgs.nixlore.dev> <194337.patch.503864768b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194337#discussion_r987788291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/or-tools/default.nix b/pkgs/development/libraries/science/math/or-tools/default.nix
> @@ -1,109 +1,95 @@
> [...]
> +    eigen
> +    glpk
>      python
> +    python.pkgs.absl-py
> +    python.pkgs.matplotlib
> +    python.pkgs.mypy-protobuf
> +    python.pkgs.pandas
> +    python.pkgs.pip

Do we really need pip and shouldn't it be in nativeBuildInputs?
