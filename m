From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] x11: Source startup files for various shells
Date: Thu, 25 Aug 2022 20:57:47 +0000
Message-ID: <187620.rc955417993@nixpkgs.nixlore.dev>
In-Reply-To: <187620.patch.a85dfbaaf116@nixpkgs.nixlore.dev>
References: <187620@nixpkgs.nixlore.dev> <187620.patch.a85dfbaaf116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187620#discussion_r955417993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -30,22 +30,69 @@ let
> [...]
> +          [ -f /etc/profile ] && . /etc/profile
> +          [ -f $HOME/.profile ] && . $HOME/.profile
> +          ;;
> +      esac
> +
> +      # X also allows initialising an environment for graphical sessions only
> +      [ -f /etc/xprofile ] && . /etc/xprofile
> +      [ -f /usr/local/etc/xprofile ] && . /usr/local/etc/xprofile

```suggestion
```
That does not exist on nixos.
