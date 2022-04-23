From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vpnc: switch to maintained fork
Date: Sat, 23 Apr 2022 16:44:25 +0000
Message-ID: <163070.rc856939406@nixpkgs.nixlore.dev>
In-Reply-To: <163070.rc852331673@nixpkgs.nixlore.dev>
References: <163070@nixpkgs.nixlore.dev> <163070.rc852331673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163070#discussion_r856939406
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/vpnc/default.nix b/pkgs/tools/networking/vpnc/default.nix
> @@ -1,29 +1,21 @@
> [...]
> -  pname = "vpnc";
> -  version = "0.5.3-post-r550";
> -  src = fetchsvn {
> -    url = "https://svn.unix-ag.uni-kl.de/vpnc";
> -    rev = "550";
> -    sha256 = "0x4ckfv9lpykwmh28v1kyzz91y1j2v48fi8q5nsawrba4q0wlrls";
> +  pname = "vpnc-unstable";
> +  version = "2021-11-04";

I actually realized that the whole version argument is not so clear as I initially thought: https://github.com/NixOS/rfcs/pull/107
