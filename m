From: "adelbertc" <adelbertc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tvm: init at 0.7.0
Date: Tue, 27 Oct 2020 17:16:26 +0000
Message-ID: <101728.rc512877750@nixpkgs.nixlore.dev>
In-Reply-To: <101728.rc512873745@nixpkgs.nixlore.dev>
References: <101728@nixpkgs.nixlore.dev> <101728.rc512873745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101728#discussion_r512877750
X-GitHub-Login: adelbertc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/tvm/default.nix b/pkgs/development/compilers/tvm/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  pname = "tvm";
> +  version = "0.7.0";
> +  src = fetchgit {
> +    url = "https://github.com/apache/incubator-tvm.git";
> +    rev = "v${version}";
> +    sha256 = "0qflpd3lw0jslyk5lqpv2v42lkqs8mkvnn6i3fdms32iskdfk6p5";
> +  };
> +  nativeBuildInputs = [ cmake git ];

The build does have some logic for detecting if it is a git checkout, but the build can succeed without it with a warning I believe.
