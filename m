From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inklingreader: init at unstable-2017-09-07
Date: Tue, 20 Sep 2022 13:10:18 +0000
Message-ID: <191982.rc975343202@nixpkgs.nixlore.dev>
In-Reply-To: <191982.rc975152290@nixpkgs.nixlore.dev>
References: <191982@nixpkgs.nixlore.dev> <191982.rc975152290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191982#discussion_r975343202
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/inklingreader/default.nix b/pkgs/tools/misc/inklingreader/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/roelj/inklingreader";
> +    description = "A GNU/Linux-friendly version of the Wacom Inkling SketchManager";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ totoroot ];
> +    platforms = lib.platforms.unix;

Thanks, fixed!
