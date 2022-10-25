From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bottles: 2022.5.28-trento-3 -> 2022.10.14.1
Date: Tue, 25 Oct 2022 07:27:01 +0000
Message-ID: <196817.rc1004101731@nixpkgs.nixlore.dev>
In-Reply-To: <196817.rc1000406360@nixpkgs.nixlore.dev>
References: <196817@nixpkgs.nixlore.dev> <196817.rc1000406360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196817#discussion_r1004101731
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
> @@ -21,75 +38,73 @@ let
> [...]
> -    gamemode # programs.gamemode.enable
> +    xdpyinfo
> +    imagemagick
> +    procps
> +
> +    gamescope
>      mangohud
> +    vmtouch

We miss any integration?
