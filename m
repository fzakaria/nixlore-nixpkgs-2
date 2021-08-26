From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnping: init at 2021-04-04
Date: Thu, 26 Aug 2021 00:36:17 +0000
Message-ID: <135026.rc696203543@nixpkgs.nixlore.dev>
In-Reply-To: <135026.patch.fd5a074a9b69@nixpkgs.nixlore.dev>
References: <135026@nixpkgs.nixlore.dev> <135026.patch.fd5a074a9b69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135026#discussion_r696203543
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/cnping/default.nix b/pkgs/tools/networking/cnping/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    cp cnping $out/bin/cnping
> +    cp cnping.1 $out/share/man/man1/cnping.1
> +  '';
> +
> +  meta = with lib; {
> +    description = "Minimal Graphical IPV4 Ping Tool";
> +    homepage = "https://github.com/cntools/cnping";
> +    license = licenses.mit; # dual licensed, MIT-x11 & BSD-3-Clause

you can make license a list, like here https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/development/python-modules/lupa/default.nix#L23
