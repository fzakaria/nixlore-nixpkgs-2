From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alliance: 5.1.1 -> unstable-2020-12-04
Date: Fri, 17 Sep 2021 12:48:26 +0000
Message-ID: <136637.rc711026523@nixpkgs.nixlore.dev>
In-Reply-To: <136637.rc711015193@nixpkgs.nixlore.dev>
References: <136637@nixpkgs.nixlore.dev> <136637.rc711015193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136637#discussion_r711026523
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/alliance/default.nix b/pkgs/applications/science/electronics/alliance/default.nix
> @@ -1,74 +1,46 @@
> [...]
> -  preConfigure = ''
> -    mkdir -p $out/etc
> -
> -    #texlive for docs seems extreme
> -    mkdir -p $out/share/alliance
> -    mv ./documentation $out/share/alliance
> +  postPatch = ''
> +    # texlive for docs seems extreme

Yes, the documentation is still not built due to the `--replace`.
