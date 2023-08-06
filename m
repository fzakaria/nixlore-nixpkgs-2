From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: Add mirroredBoots
Date: Sun, 06 Aug 2023 12:09:55 +0000
Message-ID: <246897.c1666837667@nixpkgs.nixlore.dev>
In-Reply-To: <246897@nixpkgs.nixlore.dev>
References: <246897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246897#issuecomment-1666837667
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 
> Also see this comment about the dangers of doing so: https://github.com/NixOS/nixpkgs/issues/152155#issuecomment-1124683974

That's talking about doing mdadm raid1 on your ESP...
This is simply installing the boot loader to multiple partitions

> However I'm not sure I love the idea of mirrored boot. It seems like there is a potential for side effects by calling bootctl install multiple times as it would manipulate efivars each time.

I mean there's also `boot.loader.grub.mirroredBoots`
