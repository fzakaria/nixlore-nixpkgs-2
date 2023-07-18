From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd-sysupdate: init
Date: Tue, 18 Jul 2023 10:51:34 +0000
Message-ID: <243995.rc1266599456@nixpkgs.nixlore.dev>
In-Reply-To: <243995.patch.9b4d3b840e05@nixpkgs.nixlore.dev>
References: <243995@nixpkgs.nixlore.dev> <243995.patch.9b4d3b840e05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243995#discussion_r1266599456
X-GitHub-Login: SuperSandro2000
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

As seen in the other entries, we do not need to be afraid of more than 80 character long lines.
