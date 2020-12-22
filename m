From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux_lqx: init at 5.9.15
Date: Tue, 22 Dec 2020 13:24:11 +0000
Message-ID: <107148.rc547275544@nixpkgs.nixlore.dev>
In-Reply-To: <107148.patch.0fdf69260a0d@nixpkgs.nixlore.dev>
References: <107148@nixpkgs.nixlore.dev> <107148.patch.0fdf69260a0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107148#discussion_r547275544
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-lqx.nix b/pkgs/os-specific/linux/kernel/linux-lqx.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "zen-kernel";
> +    rev = "v${version}-lqx1";
> +    sha256 = "0ljvqf91nxpql98z75bicg5y3nzkm41rq5b0rm1kcnsk0ji829ps";
> +  };
> +
> +  extraMeta = {
> +    branch = "5.9/master";
> +    maintainers = with stdenv.lib.maintainers; [ atemu ];

Please add a description. What is "linux-lqx"? Why would I want to use it? How does it differ from the vanilla linux, how does it differ from linux-zen?
