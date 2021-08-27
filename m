From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cnping: init at 2021-04-04
Date: Fri, 27 Aug 2021 05:40:35 +0000
Message-ID: <135026.rc697166305@nixpkgs.nixlore.dev>
In-Reply-To: <135026.rc696203543@nixpkgs.nixlore.dev>
References: <135026@nixpkgs.nixlore.dev> <135026.rc696203543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135026#discussion_r697166305
X-GitHub-Login: ckiee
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

Done, thanks
