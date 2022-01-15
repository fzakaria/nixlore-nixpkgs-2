From: "cameronfyfe" <cameronfyfe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ets: init at 0.2.1
Date: Sat, 15 Jan 2022 20:11:58 +0000
Message-ID: <155076.rc785347807@nixpkgs.nixlore.dev>
In-Reply-To: <155076.rc785336339@nixpkgs.nixlore.dev>
References: <155076@nixpkgs.nixlore.dev> <155076.rc785336339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155076#discussion_r785347807
X-GitHub-Login: cameronfyfe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ets/default.nix b/pkgs/tools/misc/ets/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  preBuild = ''
> +    rm -rf fixtures
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/share/man/man1
> +    cp ets.1 $out/share/man/man1

Thanks, I figured there was something like this but didn't find it.
