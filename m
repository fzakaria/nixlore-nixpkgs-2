From: "lodi" <lodi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: boot.loader.systemd-boot.mirroredBoots
Date: Wed, 11 May 2022 16:47:13 +0000
Message-ID: <152155.c1124009212@nixpkgs.nixlore.dev>
In-Reply-To: <152155@nixpkgs.nixlore.dev>
References: <152155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152155#issuecomment-1124009212
X-GitHub-Login: lodi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be a great option to have.  I'm in the same position as you: I have one EFI partition mounted as /boot, all the other disks mdadm'ed together in "metadata 1.0" mirror on /boot2, and then I just manually rsync /boot to /boot2 after every configuration change.  Would be great for this all to be automatic.
