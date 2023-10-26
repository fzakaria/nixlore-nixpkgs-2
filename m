From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] deepin desktop environment: v20 -> v23Beta
Date: Thu, 26 Oct 2023 10:41:21 +0000
Message-ID: <257400.rc1372955424@nixpkgs.nixlore.dev>
In-Reply-To: <257400.patch.3f1eb313e002@nixpkgs.nixlore.dev>
References: <257400@nixpkgs.nixlore.dev> <257400.patch.3f1eb313e002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257400#discussion_r1372955424
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/core/dde-application-manager/default.nix b/pkgs/desktops/deepin/core/dde-application-manager/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "linuxdeepin";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-1P265xqlL/wML66nKdfTgkRx6MCpLwrt5rXu+CyeShU=";
> +  };
> +
> +  # remove this patch after next release

Is this correct? The patches strikes me as nixos specific, and i don't immediately find any fixes upstream. I may be wrong

```suggestion
```
