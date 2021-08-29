From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proxychains not finding the correct config
Date: Sun, 29 Aug 2021 10:48:40 +0000
Message-ID: <136093.c907769928@nixpkgs.nixlore.dev>
In-Reply-To: <136093@nixpkgs.nixlore.dev>
References: <136093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136093#issuecomment-907769928
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report!

I remember that sample config was added to `$out/etc` in https://github.com/NixOS/nixpkgs/pull/86225/commits/e6b5d5401e42346a0a2190ab10a7ef6442620452 as part of the [config PR](https://github.com/NixOS/nixpkgs/pull/86225/). Not sure why it suddenly causes problems (although according to its [readme](https://github.com/haad/proxychains#configuration) it looks in its root before `/etc`).

Can you try with that one commit reverted and possibly submit a PR if it helps?
