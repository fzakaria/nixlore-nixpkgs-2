From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/podman: Fix AppArmor support
Date: Thu, 02 Dec 2021 08:07:41 +0000
Message-ID: <146969.rc760844640@nixpkgs.nixlore.dev>
In-Reply-To: <146969.r821160196@nixpkgs.nixlore.dev>
References: <146969@nixpkgs.nixlore.dev> <146969.r821160196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146969#discussion_r760844640
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman-apparmor.nix b/nixos/tests/podman-apparmor.nix
> @@ -0,0 +1,63 @@
> +# This test runs podman and checks AppArmor default confinement

Need to link this test in a couple of places.

https://github.com/NixOS/nixpkgs/blob/63d559d0056f791c1cb4abd4586af9f9ba53dae2/nixos/tests/all-tests.nix#L369-L371

https://github.com/NixOS/nixpkgs/blob/352a3d75387609469fa23b0bcaaba03541e0a396/pkgs/applications/virtualization/podman/default.nix#L82-L83
