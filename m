From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tcb: shadow hardening
Date: Mon, 26 Dec 2022 04:39:00 +0000
Message-ID: <109457.c1364879339@nixpkgs.nixlore.dev>
In-Reply-To: <109457@nixpkgs.nixlore.dev>
References: <109457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109457#issuecomment-1364879339
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you convert your test case to a proper VM test?

I'll try to think of something with the dough. The required changes have not yet been added to the master branch.

> Is the passwd database not sufficient?

TCB manages only the shadow files, which are placed in the `/etc/shadow/${username}` directory.
