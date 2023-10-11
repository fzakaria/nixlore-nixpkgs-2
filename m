From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] incus: init at 0.1
Date: Wed, 11 Oct 2023 04:49:47 +0000
Message-ID: <260344.rc1354086454@nixpkgs.nixlore.dev>
In-Reply-To: <260344.r1669900204@nixpkgs.nixlore.dev>
References: <260344@nixpkgs.nixlore.dev> <260344.r1669900204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260344#discussion_r1354086454
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/incus/default.nix b/pkgs/tools/admin/incus/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +    udev.dev
> +  ];
> +
> +  ldflags = ["-s" "-w"];
> +  tags = ["libsqlite3"];
> +
> +  preBuild = ''
> +    # required for go-dqlite. See: https://github.com/canonical/lxd/pull/8939

```suggestion
   # required for go-dqlite. See: https://github.com/canonical/lxd/pull/8939
  preBuild = ''
```
