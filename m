From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subread: init 2.0.3
Date: Tue, 14 Dec 2021 02:08:24 +0000
Message-ID: <150628.rc768262569@nixpkgs.nixlore.dev>
In-Reply-To: <150628.rc768260679@nixpkgs.nixlore.dev>
References: <150628@nixpkgs.nixlore.dev> <150628.rc768260679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150628#discussion_r768262569
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/subread/default.nix b/pkgs/applications/science/biology/subread/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  meta = {
> +    description = "High-performance read alignment, quantification and mutation discovery";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib; [ jbedo ];
> +    platforms = with lib.platforms; linux ++ darwin;
> +    homepage = "http://subread.sourceforge.net/";
> +  };
> +

yeah I was going to do that, fear of `with` now XD
