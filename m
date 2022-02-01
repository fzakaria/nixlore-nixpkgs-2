From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_md2gemini:_1.8.1_=E2=86=92_1.9.0?=
Date: Tue, 01 Feb 2022 17:17:06 +0000
Message-ID: <151970.rc796822373@nixpkgs.nixlore.dev>
In-Reply-To: <151970.patch.3c26e163e65f@nixpkgs.nixlore.dev>
References: <151970@nixpkgs.nixlore.dev> <151970.patch.3c26e163e65f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151970#discussion_r796822373
X-GitHub-Login: SuperSandro2000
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

Since this is a full release now we could drop mistune_0_8? Normally we do not want to have such a situation in pythonPackages at all.
