From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer: init at 7.3.1 and 8.0.1
Date: Thu, 26 Aug 2021 15:45:31 +0000
Message-ID: <135789.rc696757772@nixpkgs.nixlore.dev>
In-Reply-To: <135789.rc696746903@nixpkgs.nixlore.dev>
References: <135789@nixpkgs.nixlore.dev> <135789.rc696746903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135789#discussion_r696757772
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cisco-packet-tracer/cisco-packet-tracer8.nix b/pkgs/applications/networking/cisco-packet-tracer/cisco-packet-tracer8.nix
> @@ -0,0 +1,121 @@
> [...]
> +, libxkbcommon
> +, libxml2
> +, libxslt
> +, makeDesktopItem
> +, makeWrapper
> +, nspr
> +, nss
> +, xlibs

This is what I am thinking about. I thought `xorg` was the old way because now we have Xorg and Wayland but the `xlibs` are still there for XWayland like apps.
