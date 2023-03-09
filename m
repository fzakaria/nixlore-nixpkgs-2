From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Thu, 09 Mar 2023 12:32:21 +0000
Message-ID: <216245.rc1130963348@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc1130702632@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc1130702632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r1130963348
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/howdy/default.nix b/pkgs/applications/system/howdy/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +, meson
> +, ninja
> +, pam
> +, pkg-config
> +, python3
> +} @ args:
> +let
> +  data = import ./sources.nix args;

No point anymore. In past versions I've used it to separate pam_howdy and howdy. I will move those into `default.nix`.
