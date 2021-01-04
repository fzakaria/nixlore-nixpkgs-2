From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: Includes the necessary patches for the build in the 5.10 kernel
Date: Mon, 04 Jan 2021 14:13:44 +0000
Message-ID: <108285.rc551339611@nixpkgs.nixlore.dev>
In-Reply-To: <108285.rc551316740@nixpkgs.nixlore.dev>
References: <108285@nixpkgs.nixlore.dev> <108285.rc551316740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108285#discussion_r551339611
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
> @@ -104,6 +104,7 @@ in stdenv.mkDerivation {
>      })
>    ++ [
>      ./qtx11extras.patch
> +    ./linux-5.10-r0drv-memobj-fix-r0.patch

Ok!
