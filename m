From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] planner: init at 0.14.91
Date: Tue, 25 Jul 2023 09:50:20 +0000
Message-ID: <245149.rc1273288636@nixpkgs.nixlore.dev>
In-Reply-To: <245149.patch.36034191ac13@nixpkgs.nixlore.dev>
References: <245149@nixpkgs.nixlore.dev> <245149.patch.36034191ac13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245149#discussion_r1273288636
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/planner/default.nix b/pkgs/applications/office/planner/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  postPatch = ''patchShebangs \
> +                  meson_post_install.sh \
> +                  tools/strip_trailing_white_space.sh \
> +                  tests/python/task-test.py'';  # grep '^#! */' -R .
> +
> +  enableParallelBuilding = true;

Already the default.

```suggestion
```
