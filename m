From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Sun, 06 Jun 2021 16:22:32 +0000
Message-ID: <123287.rc646155168@nixpkgs.nixlore.dev>
In-Reply-To: <123287.rc643107765@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.rc643107765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r646155168
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xarcan/default.nix b/pkgs/servers/x11/xarcan/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    libxcb
> +    ninja
> +    libX11
> +  ];
> +
> +  meta = with lib; {
> +    description = "Patched Xserver that bridges connections to Arcan";
> +    longDescription = "";

You set an empty one. Either add content to it or remove it
