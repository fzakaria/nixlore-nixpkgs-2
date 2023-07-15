From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_testing_bcachefs: enable quota, POSIX ACL and useful debugging for tx
Date: Sat, 15 Jul 2023 10:12:00 +0000
Message-ID: <243516.rc1264379507@nixpkgs.nixlore.dev>
In-Reply-To: <243516.rc1264210770@nixpkgs.nixlore.dev>
References: <243516@nixpkgs.nixlore.dev> <243516.rc1264210770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243516#discussion_r1264379507
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix b/pkgs/os-specific/linux/kernel/linux-testing-bcachefs.nix
> @@ -32,6 +32,13 @@
>          sha256 = diffHash;
>        };
>  
> -      extraConfig = "BCACHEFS_FS m";
> +      extraConfig = ''

Agreed.
