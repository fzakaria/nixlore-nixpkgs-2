From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaysettings: init at 2022-05-25
Date: Sun, 29 May 2022 02:29:23 +0000
Message-ID: <175218.rc884200638@nixpkgs.nixlore.dev>
In-Reply-To: <175218.patch.e52caaa8c07b@nixpkgs.nixlore.dev>
References: <175218@nixpkgs.nixlore.dev> <175218.patch.e52caaa8c07b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175218#discussion_r884200638
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/swaysettings/default.nix b/pkgs/applications/misc/swaysettings/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    xkeyboardconfig
> +  ];
> +
> +  postPatch = ''
> +    patchShebangs ./build-aux/meson/postinstall.py
> +  '';
> +
> +  meta = with lib; {

Missing maintainers
