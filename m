From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xkb-switch-i3: init at 1.8.1
Date: Fri, 25 Dec 2020 16:47:14 +0000
Message-ID: <107579.rc548891945@nixpkgs.nixlore.dev>
In-Reply-To: <107579.patch.d8235e3b1b16@nixpkgs.nixlore.dev>
References: <107579@nixpkgs.nixlore.dev> <107579.patch.d8235e3b1b16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107579#discussion_r548891945
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xkb-switch-i3/default.nix b/pkgs/tools/X11/xkb-switch-i3/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    url = "https://github.com/Zebradil/xkb-switch-i3";
> +    rev = version;
> +    sha256 = "15c19hp0n1k3w15qn97j6wp5b8hbk0mq6x3xjfn6dkkjfz1fl6cn";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ i3 jsoncpp libsigcxx libX11 libxkbfile pkg-config ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
  buildInputs = [ i3 jsoncpp libsigcxx libX11 libxkbfile ];
```
