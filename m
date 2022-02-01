From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_md2gemini:_1.8.1_=E2=86=92_1.9.0?=
Date: Tue, 01 Feb 2022 20:19:02 +0000
Message-ID: <151970.rc796975206@nixpkgs.nixlore.dev>
In-Reply-To: <151970.rc796822373@nixpkgs.nixlore.dev>
References: <151970@nixpkgs.nixlore.dev> <151970.rc796822373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151970#discussion_r796975206
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mistune/default.nix b/pkgs/development/python-modules/mistune/default.nix
> @@ -4,8 +4,9 @@ self: rec {
> [...]
>    };
>    mistune_2_0 = self.callPackage ./common.nix {
> -    version = "2.0.0rc1";
> -    sha256 = "1nd7iav1ixh9hlj4hxn6lmpava88d86ys8rqm30wgvr7gjlxnas5";
> +    version = "2.0.0";
> +    sha256 = "sha256-3nGPgtuMNzD4hdV2I3vcgZ3LuLwTQNs3jCe6iKuy13c=";
> +    format = "pyproject";
>    };

2.0 have some breaking changes, there are ~10 packages in nixpkgs that still use 0.8 and patches required to get it work with 2.0. I think it's better to handle it as separate PR.
