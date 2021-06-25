From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove wlroots_0_12 (tracking issue)
Date: Fri, 25 Jun 2021 11:03:50 +0000
Message-ID: <118838.c868419782@nixpkgs.nixlore.dev>
In-Reply-To: <118838@nixpkgs.nixlore.dev>
References: <118838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118838#issuecomment-868419782
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about that too but I was hoping we can close this before the next wlroots release. `phoc` is the main blocker, `wlroots_0_13` should be fairly easy to drop (I'm waiting for `hikari` patches and, if necessary, I might be able to patch `wio` again but I might also mark it as broken instead (until there's a maintained fork) as I don't intend to do that every release).
