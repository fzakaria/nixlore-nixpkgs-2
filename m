From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] animdl: init at 1.7.27
Date: Sun, 22 Oct 2023 10:23:58 +0000
Message-ID: <240329.rc1367878201@nixpkgs.nixlore.dev>
In-Reply-To: <240329.patch.62beb3db5bb3@nixpkgs.nixlore.dev>
References: <240329@nixpkgs.nixlore.dev> <240329.patch.62beb3db5bb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240329#discussion_r1367878201
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/animdl/default.nix b/pkgs/applications/video/animdl/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    owner = "justfoolingaround";
> +    repo = "animdl";
> +    # Using the commit hash because upstream does not have releases. https://github.com/justfoolingaround/animdl/issues/277
> +    rev = "c7c3b79198e66695e0bbbc576f9d9b788616957f";
> +    hash = "sha256-/XPVWBitFYsUkb9WMlR5F2amAPcVnDtJUgFXP2gXyNk=";
> +  };
> +
> +  format = "pyproject";

usually we put the format under the version attribute so like:
```
  pname = "animdl";
  version = "1.7.27";
  format = "pyproject";
```
so it would be nice if you move it up.
