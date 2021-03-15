From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_systemd:_allow_custom_unit_folders_to_be_config?= =?utf-8?q?ured_with_SYSTEMD=5FUNIT=E2=80=A6?=
Date: Mon, 15 Mar 2021 22:40:28 +0000
Message-ID: <116455.rc594731710@nixpkgs.nixlore.dev>
In-Reply-To: <116455.patch.5c8ed06fc9db@nixpkgs.nixlore.dev>
References: <116455@nixpkgs.nixlore.dev> <116455.patch.5c8ed06fc9db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116455#discussion_r594731710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-unit-path.nix b/nixos/tests/systemd-unit-path.nix
> @@ -0,0 +1,46 @@
> [...]
> +  exampleScript = pkgs.writeTextFile {
> +    name = "example.sh";
> +    text = ''
> +      #! ${pkgs.stdenv.shell} -e
> +
> +      while true; do
> +          echo "Example script running" >&2
> +          ${pkgs.coreutils}/bin/sleep 1

Is this cross compile friendly?
