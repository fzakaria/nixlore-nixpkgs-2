From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix some nixos-rebuild lints
Date: Fri, 26 Nov 2021 02:38:18 +0000
Message-ID: <147449.rc757195634@nixpkgs.nixlore.dev>
In-Reply-To: <147449.patch.311bfc8b7107@nixpkgs.nixlore.dev>
References: <147449@nixpkgs.nixlore.dev> <147449.patch.311bfc8b7107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147449#discussion_r757195634
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -1,4 +1,5 @@
>  #! @runtimeShell@
> +# shellcheck shell=bash

I am not sure if runtimeShell can be anything besides bash but setting it so sh would already be broken so I think it is fine setting this to bash right now.
