From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.bpycv: init at 0.2.43
Date: Sat, 08 Jan 2022 20:11:52 +0000
Message-ID: <153896.rc780704842@nixpkgs.nixlore.dev>
In-Reply-To: <153896.rc780688381@nixpkgs.nixlore.dev>
References: <153896@nixpkgs.nixlore.dev> <153896.rc780688381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153896#discussion_r780704842
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/wrapper.nix b/pkgs/applications/misc/blender/wrapper.nix
> @@ -0,0 +1,36 @@
> +{ stdenv
> +, lib
> +, blender
> +, makeWrapper
> +, python39Packages

Blender has hard-coded dependency on python 3.9
