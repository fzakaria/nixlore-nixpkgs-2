From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: 20200922 -> 20210122
Date: Mon, 01 Feb 2021 01:51:42 +0000
Message-ID: <111499.rc567524316@nixpkgs.nixlore.dev>
In-Reply-To: <111499.patch.dc90d1381f23@nixpkgs.nixlore.dev>
References: <111499@nixpkgs.nixlore.dev> <111499.patch.dc90d1381f23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111499#discussion_r567524316
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/parallel/default.nix b/pkgs/tools/misc/parallel/default.nix
> @@ -1,21 +1,14 @@
> [...]
>    };
>  
> -  patches = [
> -    ./fix-max-line-length-allowed.diff
> -  ];
> -
> -  postPatch = ''
> -    substituteInPlace src/parallel --subst-var-by coreutils ${coreutils}

I'm skeptical here. I'm willing to bet we still need these fixes?
