From: "aiotter" <aiotter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blesh: init at 2022-07-24
Date: Tue, 19 Jul 2022 00:44:31 +0000
Message-ID: <181963.rc923965723@nixpkgs.nixlore.dev>
In-Reply-To: <181963.rc923710664@nixpkgs.nixlore.dev>
References: <181963@nixpkgs.nixlore.dev> <181963.rc923710664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181963#discussion_r923965723
X-GitHub-Login: aiotter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/ble.sh/default.nix b/pkgs/shells/bash/ble.sh/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    hash = "sha256-Gfo2S1t5Kdy+8TEDS4M5yhyRShvzQIljdE0MQK1CL+4=";
> +    fetchSubmodules = true;
> +  };
> +
> +  doCheck = true;
> +
> +  postInstall = ''
> +    mkdir -p "$out/bin"

I found a (hopefully standard) solution used in fzf, which is described at nixpkgs manual.
https://nixos.org/manual/nixpkgs/unstable/#sec-shell-helpers

It seems to be better solution, but nix has no means to tell users how to use `ble.sh-share`.
This might be better described in ble.sh repository. How do you think about this?
