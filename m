From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: disable kernel compatibility checks
Date: Wed, 17 Nov 2021 12:26:04 +0000
Message-ID: <145485.c971532152@nixpkgs.nixlore.dev>
In-Reply-To: <145485@nixpkgs.nixlore.dev>
References: <145485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145485#issuecomment-971532152
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is the minimal overlay that you need to override something in zfsUnstable, because you need to override both, the kernel module and the userspace tools.

I'd be fine with this if it gets documented somewhere.

> In my opinion this is inconsequential and wrong, because now the compatibility check is complete bogus and the user is not even warned about it.

Well, if users want to use zfs against a kernel that's (not yet) officially supported, they are free to do so via e.g. an overlay as you demonstrated it above. But we as a distro should adhere to what upstream says IMHO.
