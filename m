From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/ibus: don't use xdg autostart for Gnome
Date: Wed, 08 Jun 2022 16:41:19 +0000
Message-ID: <176881.rc892611632@nixpkgs.nixlore.dev>
In-Reply-To: <176881.rc892578301@nixpkgs.nixlore.dev>
References: <176881@nixpkgs.nixlore.dev> <176881.rc892578301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176881#discussion_r892611632
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus/default.nix b/pkgs/tools/inputmethods/ibus/default.nix
> @@ -34,6 +34,7 @@
>  , buildPackages
>  , runtimeShell
>  , nixosTests
> +, ibus

Thanks, that was a remnant of previous attempt.
