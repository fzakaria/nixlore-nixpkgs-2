From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config doesn't "respect" mount options
Date: Wed, 17 Nov 2021 12:49:33 +0000
Message-ID: <146177.c971548313@nixpkgs.nixlore.dev>
In-Reply-To: <146177@nixpkgs.nixlore.dev>
References: <146177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146177#issuecomment-971548313
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I don't speak(or read) Perl but searching for flush or sync in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/grub/install-grub.pl yields no results.

@edolstra
@nh2 

Seems like you guys have touched quite a bit on this script throughout the years, would either your you mind having a look at flushing both the efi and boot partitions when installing grub like the systemd-boot install script does? :)
