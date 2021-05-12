From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pmbootstrap: init at 1.30.0
Date: Wed, 12 May 2021 16:54:33 +0000
Message-ID: <118444.rc631225936@nixpkgs.nixlore.dev>
In-Reply-To: <118444.patch.ea3137a66b37@nixpkgs.nixlore.dev>
References: <118444@nixpkgs.nixlore.dev> <118444.patch.ea3137a66b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118444#discussion_r631225936
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pmbootstrap/default.nix b/pkgs/tools/misc/pmbootstrap/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +    and not test_helpers_repo \
> +    and not test_kconfig_check \
> +    and not test_keys \
> +    and not test_pkgrel_bump \
> +    and not test_qemu_running_processes \
> +    and not test_run_core \
> +    and not test_shell_escape \
> +    and not test_version"

Please use disabledTests instead.
