From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_systemd:_allow_custom_unit_folders_to_be_config?= =?utf-8?q?ured_with_SYSTEMD=5FUNIT=E2=80=A6?=
Date: Mon, 15 Mar 2021 22:39:46 +0000
Message-ID: <116455.rc594731422@nixpkgs.nixlore.dev>
In-Reply-To: <116455.patch.5c8ed06fc9db@nixpkgs.nixlore.dev>
References: <116455@nixpkgs.nixlore.dev> <116455.patch.5c8ed06fc9db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116455#discussion_r594731422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
> @@ -82,8 +86,18 @@ in
> [...]
> +        description = ''
> +          Additional paths that get appended to the SYSTEMD_UNIT_PATH environment variable
> +          that can contain mutable unit files.
> +        '';
> +      };
>      };
>  
> +

Please revert that.
