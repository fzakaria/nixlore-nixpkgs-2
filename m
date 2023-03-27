From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.kubo: ipfs CLI only works under root
Date: Mon, 27 Mar 2023 12:21:01 +0000
Message-ID: <223289.c1485043545@nixpkgs.nixlore.dev>
In-Reply-To: <223289@nixpkgs.nixlore.dev>
References: <223289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223289#issuecomment-1485043545
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would have been fixed by https://github.com/ipfs/kubo/pull/9366 but the fix seems to have been ignored upstream.
I think I found a way to fix this without patching Kubo. Ping me in one month if I haven't gotten around to trying my idea by then.
