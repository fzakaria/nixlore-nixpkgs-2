From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] busybox: 1.35.0 -> 1.36.0
Date: Tue, 31 Jan 2023 12:57:58 +0000
Message-ID: <209106.rc1091888301@nixpkgs.nixlore.dev>
In-Reply-To: <209106.patch.976970b2bb5c@nixpkgs.nixlore.dev>
References: <209106@nixpkgs.nixlore.dev> <209106.patch.976970b2bb5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209106#discussion_r1091888301
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -50,36 +50,21 @@ in
> [...]
> -      url = "https://git.alpinelinux.org/aports/plain/main/busybox/0001-libbb-sockaddr2str-ensure-only-printable-characters-.patch?id=ed92963eb55bbc8d938097b9ccb3e221a94653f4";
> -      sha256 = "sha256-yviw1GV+t9tbHbY7YNxEqPi7xEreiXVqbeRyf8c6Awo=";
> -    })
> -    (fetchurl {
> -      name = "CVE-2022-28391.patch";
> -      url = "https://git.alpinelinux.org/aports/plain/main/busybox/0002-nslookup-sanitize-all-printed-strings-with-printable.patch?id=ed92963eb55bbc8d938097b9ccb3e221a94653f4";
> -      sha256 = "sha256-vl1wPbsHtXY9naajjnTicQ7Uj3N+EQ8pRNnrdsiow+w=";
> -    })

Why were the CVE-2022-28391 patches dropped?  I don't see any fixes for them in the release.
