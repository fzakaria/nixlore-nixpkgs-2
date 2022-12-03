From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnsmasq: Use attrs instead of plain text config
Date: Sat, 03 Dec 2022 12:02:54 +0000
Message-ID: <196837.c1336145216@nixpkgs.nixlore.dev>
In-Reply-To: <196837@nixpkgs.nixlore.dev>
References: <196837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196837#issuecomment-1336145216
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of course!
> 
> Idle thought, I suspect there's going to be plenty of conflicts like this, until the release note grows big enough that the insert in arbitrary position works well for the merge resolution. I wonder if we could have the release note options included as files, as a glob (e.g. `release-notes/23.05/*.md`), adding new files wouldn't have conflicts like this?

That seems like a good idea, but I think it's not a big deal that stuff like this happens, release notes grows big enough very quickly in general, you can rebase if you want :).
