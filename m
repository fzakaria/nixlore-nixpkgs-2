From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 247.3 -> 247.6
Date: Thu, 01 Apr 2021 09:46:41 +0000
Message-ID: <118202.rc605521597@nixpkgs.nixlore.dev>
In-Reply-To: <118202.rc605476231@nixpkgs.nixlore.dev>
References: <118202@nixpkgs.nixlore.dev> <118202.rc605476231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118202#discussion_r605521597
X-GitHub-Login: Mic92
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

Fixed for the future by using: https://github.com/NixOS/nixpkgs/pull/118202/files#diff-a284772b505bd573f834b58591d380128545257d9e02601dbe112548526c8710R132
