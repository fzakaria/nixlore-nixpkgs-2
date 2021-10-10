From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendht: support proxy
Date: Sun, 10 Oct 2021 16:28:18 +0000
Message-ID: <140746.rc725664103@nixpkgs.nixlore.dev>
In-Reply-To: <140746.rc725042661@nixpkgs.nixlore.dev>
References: <140746@nixpkgs.nixlore.dev> <140746.rc725042661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140746#discussion_r725664103
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opendht/default.nix b/pkgs/development/libraries/opendht/default.nix
> @@ -1,6 +1,23 @@
> [...]
> +, libargon2
> +, jsoncpp ? null
> +, restinio ? null
> +, http-parser ? null
> +, openssl ? null
> +, fmt ? null
> +, enableProxyServer ? false
> +, enableProxyClient ? false

Done.
