From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny-desktop: init at 2.1.1
Date: Sun, 07 Aug 2022 09:16:43 +0000
Message-ID: <185427.rc939635161@nixpkgs.nixlore.dev>
In-Reply-To: <185427.rc939552672@nixpkgs.nixlore.dev>
References: <185427@nixpkgs.nixlore.dev> <185427.rc939552672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185427#discussion_r939635161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, dpkg
> +, fetchurl
> +, autoPatchelfHook
> +, openssl
> +, gnused
> +, webkitgtk
> +, makeWrapper
> +, disableCompositing ? false # https://bugs.webkit.org/show_bug.cgi?id=180739

I don't think we are doing this anywhere else. I would recommend to set the environment variable in ``environment.variable`` to fix this globally.
