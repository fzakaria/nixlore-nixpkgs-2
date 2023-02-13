From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: 9.1p1 -> 9.2p1
Date: Mon, 13 Feb 2023 15:22:24 +0000
Message-ID: <214196.rc1104620684@nixpkgs.nixlore.dev>
In-Reply-To: <214196.rc1094710357@nixpkgs.nixlore.dev>
References: <214196@nixpkgs.nixlore.dev> <214196.rc1094710357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214196#discussion_r1104620684
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssh.nix b/nixos/modules/programs/ssh.nix
> @@ -310,6 +310,8 @@ in
>            XAuthLocation ${pkgs.xorg.xauth}/bin/xauth
>          ''}
>  
> +        EnableEscapeCommandline yes
> +

Yeah I will do it downstream instead…
