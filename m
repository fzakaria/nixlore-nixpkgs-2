From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfsUnstable: make it compatible again with 6.2.8 and potentially 6.3
Date: Mon, 27 Mar 2023 10:33:42 +0000
Message-ID: <222946.c1484903981@nixpkgs.nixlore.dev>
In-Reply-To: <222946@nixpkgs.nixlore.dev>
References: <222946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222946#issuecomment-1484903981
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius I got an issue trying to load this. systemd Stage 1 says: `Invalid  ELF Header` (maybe the word "magic") was in there too along with `zfs modules are not loaded`. Is there anything else that would have changed?

Reference: I have ZFS root with vfat boot partition that includes the decryption key for the encrypted pool for ZFS. An older commit with 6.1.x worked, but pulling more recently even the 6.1.x doesn't work. Rolling back so far has worked.
