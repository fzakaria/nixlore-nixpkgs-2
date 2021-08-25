From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.usrBinEnv: add
Date: Wed, 25 Aug 2021 14:00:51 +0000
Message-ID: <135670.rc695783067@nixpkgs.nixlore.dev>
In-Reply-To: <135670.patch.14b61efa8736@nixpkgs.nixlore.dev>
References: <135670@nixpkgs.nixlore.dev> <135670.patch.14b61efa8736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135670#discussion_r695783067
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -759,6 +759,13 @@ rec {
>      ];
>    };
>  
> +  # This provides a /usr/bin/env, for shell scripts using the
> +  # "/usr/bin/env executable" shebang.

```suggestion
  # "#!/usr/bin/env executable" shebang.
```
