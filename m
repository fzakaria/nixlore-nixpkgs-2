From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-flashback: fix screenshot key and screen not locking when idle
Date: Sat, 27 May 2023 20:24:09 +0000
Message-ID: <233920.c1565666461@nixpkgs.nixlore.dev>
In-Reply-To: <233920@nixpkgs.nixlore.dev>
References: <233920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233920#issuecomment-1565666461
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would probably still remove `gnome-flashback-{compiz,metacity}` since having it and not being used can be confusing (e.g. people can try patching it to no effect).
