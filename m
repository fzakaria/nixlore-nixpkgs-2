From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "grub2: Properly disable zfs by default"
Date: Sat, 17 Apr 2021 15:02:40 +0000
Message-ID: <119708.c821836592@nixpkgs.nixlore.dev>
In-Reply-To: <119708@nixpkgs.nixlore.dev>
References: <119708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119708#issuecomment-821836592
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I am not sure why grub zfs support is needed if you don't boot from zfs...
Well nevertheless now it is impossible to have zfs specified in any mounts and not have grub with zfs unless you force it not to.
