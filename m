From: "shadowrylander" <shadowrylander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 0.8.4 -> 2.0.0-rc1
Date: Fri, 28 Aug 2020 13:14:45 +0000
Message-ID: <96432.c682555289@nixpkgs.nixlore.dev>
In-Reply-To: <96432@nixpkgs.nixlore.dev>
References: <96432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96432#issuecomment-682555289
X-GitHub-Login: shadowrylander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, so, two things:
* I'm using it to create a new zpool, using a Gnome3 ISO I created with the module file
* I just realized that, while I had included `zfs` in the supported filesystems (the lists of strings), I hadn't included `zfsUnstable`, which could be why my kmod value didn't change.

I'm trying to create the zpool again with a new ISO with the changes.
