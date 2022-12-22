From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd: document what `scriptArgs` is for
Date: Thu, 22 Dec 2022 23:06:34 +0000
Message-ID: <207268.rc1055918770@nixpkgs.nixlore.dev>
In-Reply-To: <207268.rc1055915529@nixpkgs.nixlore.dev>
References: <207268@nixpkgs.nixlore.dev> <207268.rc1055915529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207268#discussion_r1055918770
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-aux/pandoc-filters/link-unix-man-references.lua b/doc/build-aux/pandoc-filters/link-unix-man-references.lua
> @@ -3,10 +3,31 @@ Turns a manpage reference into a link, when a mapping is defined below.
> [...]
> +  ["systemd.socket(5)"] = "https://www.freedesktop.org/software/systemd/man/systemd.socket.html",
>    ["systemd.timer(5)"] = "https://www.freedesktop.org/software/systemd/man/systemd.timer.html",
> +  ["systemd.unit(5)"] = "https://www.freedesktop.org/software/systemd/man/systemd.unit.html",
> +  ["timesyncd.conf(5)"] = "https://www.freedesktop.org/software/systemd/man/timesyncd.conf.html",
> +  ["tmpfiles.d(5)"] = "https://www.freedesktop.org/software/systemd/man/tmpfiles.d.html",
> +  ["systemd.time(7)"] = "https://www.freedesktop.org/software/systemd/man/systemd.time.html",
> +  ["systemd-fstab-generator(8)"] = "https://www.freedesktop.org/software/systemd/man/systemd-fstab-generator.html",
> +  ["systemd-networkd-wait-online.service(8)"] = "https://www.freedesktop.org/software/systemd/man/systemd-networkd-wait-online.service.html",

Yep, see https://github.com/NixOS/nixpkgs/pull/207268#issuecomment-1362940973
