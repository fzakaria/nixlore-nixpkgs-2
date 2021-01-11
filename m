From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netsniff-ng: 0.6.7 -> 0.6.8
Date: Mon, 11 Jan 2021 21:48:18 +0000
Message-ID: <109049.rc555361457@nixpkgs.nixlore.dev>
In-Reply-To: <109049.patch.dd910184f763@nixpkgs.nixlore.dev>
References: <109049@nixpkgs.nixlore.dev> <109049.patch.dd910184f763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109049#discussion_r555361457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netsniff-ng/default.nix b/pkgs/tools/networking/netsniff-ng/default.nix
> @@ -1,23 +1,53 @@
> [...]
> +, libnet
> +, libnetfilter_conntrack
> +, libnl
> +, libpcap
> +, libsodium
> +, liburcu
> +, ncurses
> +, pkgconfig

```suggestion
, pkg-config
```
