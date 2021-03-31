From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pcsctools: use the local smartcard list
Date: Wed, 31 Mar 2021 19:28:42 +0000
Message-ID: <97440.rc605164052@nixpkgs.nixlore.dev>
In-Reply-To: <97440.patch.26f149a3d9e2@nixpkgs.nixlore.dev>
References: <97440@nixpkgs.nixlore.dev> <97440.patch.26f149a3d9e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97440#discussion_r605164052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pcsclite/default.nix b/pkgs/tools/security/pcsclite/default.nix
> @@ -1,4 +1,15 @@
> [...]
> +, autoreconfHook
> +, pkg-config
> +, perl
> +, python3
> +, dbus
> +, polkit ? null
> +, systemd ? null
> +, IOKit ? null

```suggestion
, polkit
, systemd
, IOKit
```

If we get any error here than we did something wrong and darwin will be broken because something is null.
