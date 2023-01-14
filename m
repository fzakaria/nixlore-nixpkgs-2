From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: disable tests which fail in the sandbox (no uid==1000)
Date: Sat, 14 Jan 2023 05:52:08 +0000
Message-ID: <210111.c1382669213@nixpkgs.nixlore.dev>
In-Reply-To: <210111@nixpkgs.nixlore.dev>
References: <210111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210111#issuecomment-1382669213
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, it's a heisenbug.  Everything built fine without this.  WTF.

PS, it sometimes takes me a while to respond to mentions on IRC.  I deliberately don't have any kind of audio or desktop notification for synchronous chat.  I appreciate the usefulness of IRC/tox/etc, but from a productivity/willpower standpoint I have to be really careful with it.  So if you see me commenting here on github but I haven't replied to a message on IRC for multiple hours I'm not ignoring you!  I just can't let myself do interrupt-driven chat, it doesn't work for me.
