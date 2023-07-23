From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using systemd in initrd, journald's configuration is not respected
Date: Sun, 23 Jul 2023 20:03:15 +0000
Message-ID: <244892.c1646947502@nixpkgs.nixlore.dev>
In-Reply-To: <244892@nixpkgs.nixlore.dev>
References: <244892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244892#issuecomment-1646947502
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not entirely sure if we should make these things the same by default or not. I suppose it's probably a good idea?

We could check to see what other distributions do, e.g. if you modify their journald.conf and rebuild the initrd, we could see whether the new journald.conf config gets copied into the initrd or not.

Either way, there should be a way to override the default, of course.

I'll try using that option. Thanks!
