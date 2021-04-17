From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "grub2: Properly disable zfs by default"
Date: Sat, 17 Apr 2021 17:01:57 +0000
Message-ID: <119708.c821854195@nixpkgs.nixlore.dev>
In-Reply-To: <119708@nixpkgs.nixlore.dev>
References: <119708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119708#issuecomment-821854195
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well for my systems that was always the case as boot.initrd.supportedFilesystems was extended to have zfs based on my mountpoints. If a filesystem is marked as `requiredForBoot` zfs will be in initrd and grub configured correctly.
