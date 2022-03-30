From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Mass expanding of platforms from linux to unix
Date: Wed, 30 Mar 2022 06:19:34 +0000
Message-ID: <166371.rc838156560@nixpkgs.nixlore.dev>
In-Reply-To: <166371.patch.a6dbbdf4e6ac@nixpkgs.nixlore.dev>
References: <166371@nixpkgs.nixlore.dev> <166371.patch.a6dbbdf4e6ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166371#discussion_r838156560
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/docker-machine/kvm2.nix b/pkgs/applications/networking/cluster/docker-machine/kvm2.nix
> @@ -22,6 +22,6 @@ buildGoModule rec {
>      description = "KVM2 driver for docker-machine";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ tadfisher atkinschang ];
> -    platforms = platforms.linux;

Again, why?
