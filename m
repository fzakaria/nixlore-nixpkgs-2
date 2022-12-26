From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo: init at 1.18.0-rc1-1
Date: Mon, 26 Dec 2022 21:03:57 +0000
Message-ID: <207796.rc1057344415@nixpkgs.nixlore.dev>
In-Reply-To: <207796.patch.14d25dc0ef0c@nixpkgs.nixlore.dev>
References: <207796@nixpkgs.nixlore.dev> <207796.patch.14d25dc0ef0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207796#discussion_r1057344415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/forgejo/default.nix b/pkgs/applications/version-management/forgejo/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  pname = "forgejo";
> +  version = "1.18.0-rc1-1";
> +
> +  src = fetchurl {
> +    name = "${pname}-src-${version}.tar.gz";
> +    url = "https://codeberg.org/attachments/976c426a-3e04-49ff-9762-47fab50624a3";
> +    hash = "sha256-kreBMHlMVB1UeG67zMbszGrgjaROateCRswH7GrKnEw=";
> +  };

```suggestion
  src = fetchurl {
    name = "${pname}-src-${version}.tar.gz";
    # see https://codeberg.org/forgejo/forgejo/releases
    url = "https://codeberg.org/attachments/976c426a-3e04-49ff-9762-47fab50624a3";
    hash = "sha256-kreBMHlMVB1UeG67zMbszGrgjaROateCRswH7GrKnEw=";
  };
```
