From: "Baitinq" <Baitinq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smart-wallpaper: init at unstable-2022-09-01
Date: Thu, 01 Sep 2022 20:04:19 +0000
Message-ID: <189301.rc961055649@nixpkgs.nixlore.dev>
In-Reply-To: <189301.rc961001437@nixpkgs.nixlore.dev>
References: <189301@nixpkgs.nixlore.dev> <189301.rc961001437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189301#discussion_r961055649
X-GitHub-Login: Baitinq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/smart-wallpaper/default.nix b/pkgs/tools/X11/smart-wallpaper/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp smart-wallpaper $out/bin/smart-wallpaper
> +    wrapProgram $out/bin/smart-wallpaper \
> +      --prefix PATH : ${lib.makeBinPath [ xdpyinfo killall xwinwrap ]}
> +  '';
> +
> +  meta = with lib; {

I dont think it can, Ill add it as a linux platform then:) Thank you.
