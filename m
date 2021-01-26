From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.6.12 -> 2.0.10
Date: Tue, 26 Jan 2021 19:17:38 +0000
Message-ID: <110863.rc564768056@nixpkgs.nixlore.dev>
In-Reply-To: <110863.rc564692127@nixpkgs.nixlore.dev>
References: <110863@nixpkgs.nixlore.dev> <110863.rc564692127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110863#discussion_r564768056
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mqtt/mosquitto/1.x.nix b/pkgs/servers/mqtt/mosquitto/1.x.nix
> @@ -1,15 +1,26 @@
> [...]
> +, libxslt
> +, c-ares
> +, libuuid
> +, libuv
> +, libwebsockets_3_1
> +, openssl
> +, systemd ? null
> +, withSystemd ? stdenv.isLinux

In 8c00b51
