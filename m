From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Add patch to fix incorrect permissions on samba >= 2.0.5
Date: Thu, 18 Nov 2021 01:35:48 +0000
Message-ID: <145573.c972421342@nixpkgs.nixlore.dev>
In-Reply-To: <145573@nixpkgs.nixlore.dev>
References: <145573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145573#issuecomment-972421342
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My `samba` shared folder is working for Windows 7 guest. Is this a thing for newer Windows versions?

@bb2020 Are you using the `-net user,smb=/path/to/folder` QEMU option for your Samba share? That's what the patch fixes.
