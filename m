From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] make openFirewall options to false for NixOS services
Date: Mon, 05 Dec 2022 11:09:53 +0000
Message-ID: <204618.rc1039455932@nixpkgs.nixlore.dev>
In-Reply-To: <204618.rc1039409129@nixpkgs.nixlore.dev>
References: <204618@nixpkgs.nixlore.dev> <204618.rc1039409129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204618#discussion_r1039455932
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -27,6 +27,14 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - `services.sourcehut.dispatch` and the corresponding package (`sourcehut.dispatchsrht`) have been removed due to [upstream deprecation](https://sourcehut.org/blog/2022-08-01-dispatch-deprecation-plans/).
>  
> +- The `snapserver` module option `openFirewall` default value has been changed from `true` to `false`. You will need to explicitely set this option to `true`, or configure your firewall.

I'll do that, and this even caught an issue! The module for avahi is `avahi` and not `avahi-daemon`.
