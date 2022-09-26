From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxgtk32: init at 3.2.1
Date: Mon, 26 Sep 2022 20:17:58 +0000
Message-ID: <191729.rc980463379@nixpkgs.nixlore.dev>
In-Reply-To: <191729.rc979776478@nixpkgs.nixlore.dev>
References: <191729@nixpkgs.nixlore.dev> <191729.rc979776478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191729#discussion_r980463379
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/wxGTK32.nix b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
> @@ -0,0 +1,147 @@
> [...]
> +, libXinerama
> +, libXtst
> +, libXxf86vm
> +, pkg-config
> +, xorgproto
> +, compat28 ? false
> +, compat30 ? true
> +, unicode ? true

I don't know. It's coming from other versions.
