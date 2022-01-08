From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/phosh: add Phosh, the Phone Shell
Date: Sat, 08 Jan 2022 03:09:43 +0000
Message-ID: <153940.rc780624455@nixpkgs.nixlore.dev>
In-Reply-To: <153940.patch.e0daeb01a780@nixpkgs.nixlore.dev>
References: <153940@nixpkgs.nixlore.dev> <153940.patch.e0daeb01a780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153940#discussion_r780624455
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/phosh.nix b/nixos/modules/services/x11/desktop-managers/phosh.nix
> @@ -0,0 +1,69 @@
> [...]
> +        '';
> +      };
> +
> +      user = mkOption {
> +        type = types.string;
> +      };
> +
> +      group = mkOption {

This needs a description, and to be made mandatory.
