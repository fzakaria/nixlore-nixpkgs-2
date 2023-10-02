From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: init at v2023.10.06
Date: Mon, 02 Oct 2023 18:13:48 +0000
Message-ID: <258301.rc1343005209@nixpkgs.nixlore.dev>
In-Reply-To: <258301.rc1342892999@nixpkgs.nixlore.dev>
References: <258301@nixpkgs.nixlore.dev> <258301.rc1342892999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258301#discussion_r1343005209
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dosbox-x/default.nix b/pkgs/applications/emulators/dosbox-x/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    ./autogen.sh
> +    pushd vs/sdlnet
> +    ./build-dosbox.sh
> +    popd
> +  '';
> +
> +  configureFlags = [ "--enable-sdl2" ];
> +  hardeningDisable = [ "format" ];

I'll add a comment to https://github.com/joncampbell123/dosbox-x/issues/4436
