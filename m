From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Sun, 30 May 2021 18:13:23 +0000
Message-ID: <123287.rc642110211@nixpkgs.nixlore.dev>
In-Reply-To: <123287.rc642100841@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.rc642100841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r642110211
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xarcan/default.nix b/pkgs/servers/x11/xarcan/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +, libxcb
> +, ninja
> +, libX11
> +}:
> +
> +let
> +  pname = "xarcan";
> +

No one separates these attributes by a newline, and there is no reason to use it here. It does not even help the readability of code.
