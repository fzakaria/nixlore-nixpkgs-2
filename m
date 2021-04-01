From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 247.3 -> 247.6
Date: Thu, 01 Apr 2021 08:38:01 +0000
Message-ID: <118202.rc605476231@nixpkgs.nixlore.dev>
In-Reply-To: <118202.patch.1c3a4dbc0dd2@nixpkgs.nixlore.dev>
References: <118202@nixpkgs.nixlore.dev> <118202.patch.1c3a4dbc0dd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118202#discussion_r605476231
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0001-Start-device-units-for-uninitialised-encrypted-devic.patch b/pkgs/os-specific/linux/systemd/0001-Start-device-units-for-uninitialised-encrypted-devic.patch
> @@ -1,19 +1,24 @@
> [...]
> 
>  This is necessary because the NixOS service that initialises the
>  filesystem depends on the appearance of the device unit.  Also, this
>  makes more sense to me: the device is ready; it's the filesystem
>  that's not, but taking care of that is the responsibility of the mount
>  unit.  (However, this ignores the fsck unit, so it's not perfect...)
> +
> +Signed-off-by: Jörg Thalheim <joerg@thalheim.io>

These should probably not be here.
