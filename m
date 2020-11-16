From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 246.6 -> 247
Date: Mon, 16 Nov 2020 12:02:24 +0000
Message-ID: <102355.rc524191224@nixpkgs.nixlore.dev>
In-Reply-To: <102355.rc523747217@nixpkgs.nixlore.dev>
References: <102355@nixpkgs.nixlore.dev> <102355.rc523747217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102355#discussion_r524191224
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -70,6 +71,7 @@
>  , withMachined ? true
>  , withNetworkd ? true
>  , withNss ? true
> +, withOomd ? true

It requires a service
example/systemd/system/systemd-oomd.service
and some dbus stuff. Right now its not enabled.
share/dbus-1/system.d/org.freedesktop.oom1.conf
