From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: introduce `virtualisation.directBoot`
Date: Fri, 09 Jun 2023 13:47:59 +0000
Message-ID: <234034.c1584607082@nixpkgs.nixlore.dev>
In-Reply-To: <234034@nixpkgs.nixlore.dev>
References: <234034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234034#issuecomment-1584607082
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we rename/remove options in-between releases do we still have to do the `mkRemovedOptionModule` dance? If yes, might it be worth to do the `bootMethod` enum variant instead of this change?

Yes, we still need to do this. I won't have any bandwidth to drive the `bootMethod` change soon, so if you are okay with waiting potentially some weeks/months, that's fine for me :).
