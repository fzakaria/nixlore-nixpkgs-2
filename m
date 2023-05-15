From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-one-mono: init at 1.0.0
Date: Mon, 15 May 2023 02:26:07 +0000
Message-ID: <231784.rc1193272164@nixpkgs.nixlore.dev>
In-Reply-To: <231784.rc1193195394@nixpkgs.nixlore.dev>
References: <231784@nixpkgs.nixlore.dev> <231784.rc1193195394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231784#discussion_r1193272164
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/intel-one-mono/default.nix b/pkgs/data/fonts/intel-one-mono/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    stripRoot = false;
> +  };
> +
> +  dontPatch = true;
> +  dontConfigure = true;
> +  dontBuild = true;
> +  doCheck = false;
> +  dontFixup = true;

I copied it all from some other existing font. I have no idea.
