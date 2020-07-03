From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu-vm: Fix useBootLoader, remove `/boot` read-only restriction
Date: Fri, 03 Jul 2020 12:40:11 +0000
Message-ID: <92122.c653529109@nixpkgs.nixlore.dev>
In-Reply-To: <92122@nixpkgs.nixlore.dev>
References: <92122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92122#issuecomment-653529109
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also FYI @edolstra that this removes the `ro` mount of `/boot` in the VM (the commit that added that is very old, since the beginning of the VM stuff).

CCing also the reviewers I put on #85895, @OmnipotentEntity, @Mic92, @symphorien, @emilazy.
