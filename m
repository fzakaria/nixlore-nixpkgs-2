From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Sat, 07 Oct 2023 03:55:03 +0000
Message-ID: <243242.rc1349455434@nixpkgs.nixlore.dev>
In-Reply-To: <243242.rc1342637895@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev> <243242.rc1342637895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#discussion_r1349455434
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -146,17 +149,21 @@ assert withCoredump -> withCompression;
>  assert withHomed -> withCryptsetup;
>  assert withHomed -> withPam;
>  assert withUkify -> withEfi;
> +assert withRepart -> withCryptsetup;
> +assert withBootloader -> withEfi;

https://github.com/NixOS/nixpkgs/pull/259510
