From: "vdot0x23" <vdot0x23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdiscover: init at 0.8.1
Date: Fri, 19 Nov 2021 19:13:12 +0000
Message-ID: <145184.rc753452013@nixpkgs.nixlore.dev>
In-Reply-To: <145184.rc753282216@nixpkgs.nixlore.dev>
References: <145184@nixpkgs.nixlore.dev> <145184.rc753282216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145184#discussion_r753452013
X-GitHub-Login: vdot0x23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netdiscover/default.nix b/pkgs/tools/networking/netdiscover/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "13fp9rfr9vh756m5wck76zbcr0296ir52dahzlqdr52ha9vrswbb";
> +  };
> +
> +  buildInputs = [ libpcap libnet autoreconfHook ];
> +
> +  autoreconfPhase = "./autogen.sh";

I think the hook runs `autoconf`but that is also what `autogen.sh` does https://github.com/netdiscover-scanner/netdiscover/blob/master/autogen.sh
