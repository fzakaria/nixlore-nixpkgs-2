From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 1.6.12 -> 2.0.10
Date: Tue, 26 Jan 2021 17:23:50 +0000
Message-ID: <110863.rc564691917@nixpkgs.nixlore.dev>
In-Reply-To: <110863.r576583979@nixpkgs.nixlore.dev>
References: <110863@nixpkgs.nixlore.dev> <110863.r576583979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110863#discussion_r564691917
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mqtt/mosquitto/2.x.nix b/pkgs/servers/mqtt/mosquitto/2.x.nix
> @@ -0,0 +1,65 @@
> [...]
> +, libxslt
> +, c-ares
> +, libuuid
> +, libuv
> +, libwebsockets_3_1
> +, openssl
> +, systemd ? null
> +, withSystemd ? stdenv.isLinux

```suggestion
, withSystemd ? stdenv.isLinux
, systemd
```
