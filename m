From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openvpn3: refactor the build
Date: Thu, 02 Jun 2022 18:36:50 +0000
Message-ID: <173937.rc888272795@nixpkgs.nixlore.dev>
In-Reply-To: <173937.rc888163084@nixpkgs.nixlore.dev>
References: <173937@nixpkgs.nixlore.dev> <173937.rc888163084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173937#discussion_r888272795
X-GitHub-Login: SuperSandro2000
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

packages for different OS's normally don't get a different attr.
