From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd-sysupdate: init
Date: Tue, 18 Jul 2023 15:44:56 +0000
Message-ID: <243995.rc1266973064@nixpkgs.nixlore.dev>
In-Reply-To: <243995.rc1266599456@nixpkgs.nixlore.dev>
References: <243995@nixpkgs.nixlore.dev> <243995.rc1266599456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243995#discussion_r1266973064
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -26,6 +26,10 @@
>  
>  - [trust-dns](https://trust-dns.org/), a Rust based DNS server built to be safe and secure from the ground up. Available as [services.trust-dns](#opt-services.trust-dns.enable).
>  
> +- [systemd-sysupdate](https://www.freedesktop.org/software/systemd/man/systemd-sysupdate.html),
> +  atomically updates the host OS, container images, portable service images or
> +  other sources. Available as [systemd.sysupdate](opt-systemd.sysupdate).

I find long lines hard to read. However, I don't feel to strongly about it. So I changed it.
