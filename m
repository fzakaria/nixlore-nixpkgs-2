From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncoid: unable to destroy snapshots
Date: Sat, 25 Feb 2023 06:26:22 +0000
Message-ID: <216614.c1445009635@nixpkgs.nixlore.dev>
In-Reply-To: <216614@nixpkgs.nixlore.dev>
References: <216614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216614#issuecomment-1445009635
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right now I still haven't gotten raw encrypted streams to send, despite setting the option in my Syncoid config. The dataset on the receiving end is plaintext, and it's compression settings are whatever I configured the destination pool to have at that point.

With the config above (original issue comment), and the added `localSourceAllow` and `localTargetAllow` permissions from my previous comment, the encrypted datasets being sent are still encrypted on the target host.  I verified this by trying to mount them on the remote host, and I get the error about the encryption key not being loaded.
