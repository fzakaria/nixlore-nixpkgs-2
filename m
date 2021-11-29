From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: CONFIG_ASHMEM=y, CONFIG_ANDROID=y
Date: Mon, 29 Nov 2021 04:33:15 +0000
Message-ID: <145768.c981284676@nixpkgs.nixlore.dev>
In-Reply-To: <145768@nixpkgs.nixlore.dev>
References: <145768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145768#issuecomment-981284676
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>A sync object driver that uses a 32bit counter to coordinate synchronization. Useful when there is no hardware primitive backing the synchronization.

>WARNING: improper use of this can result in deadlocking kernel drivers from userspace. Intended for test and debug only.

https://cateee.net/lkddb/web-lkddb/SW_SYNC.html

I don't see why it would be good to have it
