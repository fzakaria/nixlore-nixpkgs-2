From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Thu, 13 Jul 2023 11:47:39 +0000
Message-ID: <243242.rc1262443158@nixpkgs.nixlore.dev>
In-Reply-To: <243242.patch.c56ec54ba53a@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev> <243242.patch.c56ec54ba53a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#discussion_r1262443158
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -141,6 +142,7 @@ assert withCoredump -> withCompression;
>  assert withHomed -> withCryptsetup;
>  assert withHomed -> withPam;
>  assert withUkify -> withEfi;
> +assert withRepart -> withCryptsetup;

Thanks for adding the assertion :-)
