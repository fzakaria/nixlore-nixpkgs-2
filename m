From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oddjob: init at 0.34.7
Date: Tue, 18 Jul 2023 15:04:23 +0000
Message-ID: <241974.rc1266913446@nixpkgs.nixlore.dev>
In-Reply-To: <241974.patch.6bc52c386fe9@nixpkgs.nixlore.dev>
References: <241974@nixpkgs.nixlore.dev> <241974.patch.6bc52c386fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241974#discussion_r1266913446
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/oddjob/default.nix b/pkgs/os-specific/linux/oddjob/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, stdenv
> +, autoreconfHook
> +, dbus
> +, libxml2
> +, pam
> +, pkg-config
> +, systemd
> +}:

```suggestion
}:

```
