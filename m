From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: fix pc files
Date: Mon, 07 Dec 2020 08:01:24 +0000
Message-ID: <106044.c739744839@nixpkgs.nixlore.dev>
In-Reply-To: <106044@nixpkgs.nixlore.dev>
References: <106044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106044#issuecomment-739744839
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh so Lennart actually asked our feedback before making this regression and I wrongfully assumed we only used the `libsystemd.pc` file (which does preserves the `prefix`) and thus this change would be safe to merge... I'm sorry :(

This means there might be some goodwill to undo this change upstream if we argue for it loudly enough.

But the patch is small so I'm ok carrying it in our tree to unblock ourselves. 

I'll get a link to the original discussion
