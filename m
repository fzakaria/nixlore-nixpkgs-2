From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 16:35:42 +0000
Message-ID: <173937.rc888163084@nixpkgs.nixlore.dev>
In-Reply-To: <173937.patch.445f0e645e3d@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.patch.445f0e645e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888163084
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openvpn3/default.nix b/pkgs/tools/networking/openvpn3/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +  configureFlags = [ "--enable-bash-completion" "--enable-addons-aws" "--disable-selinux-build" "--disable-build-test-progs" ];
> +
> +  NIX_LDFLAGS = "-lpthread";
> +
> +  meta = with lib; {
> +    description = "OpenVPN 3 Linux client";
> +    license = licenses.agpl3Plus;
> +    homepage = "https://github.com/OpenVPN/openvpn3-linux/";

Maybe call this package `openvpn3-linux` then, instead of `openvpn3`?
