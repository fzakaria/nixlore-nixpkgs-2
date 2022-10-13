From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia-x11: 495.46 -> 520.56.06
Date: Thu, 13 Oct 2022 19:25:28 +0000
Message-ID: <195778.rc995038356@nixpkgs.nixlore.dev>
In-Reply-To: <195778.patch.e0dd41cde206@nixpkgs.nixlore.dev>
References: <195778@nixpkgs.nixlore.dev> <195778.patch.e0dd41cde206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195778#discussion_r995038356
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -37,10 +37,11 @@ rec {
>    };
>  
>    latest = selectHighestVersion production (generic {
> -    version = "495.46";

The commit diff does not match the PR title :eyes:
