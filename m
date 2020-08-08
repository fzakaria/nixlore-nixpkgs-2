From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: sysconfdir is "$out/etc" on Darwin, but "/etc" on all other platforms
Date: Sat, 08 Aug 2020 14:11:28 +0000
Message-ID: <93784.c670933556@nixpkgs.nixlore.dev>
In-Reply-To: <93784@nixpkgs.nixlore.dev>
References: <93784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93784#issuecomment-670933556
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the delay.

> One of the maintainers of the git package would have to weigh in on this, I think -- I can't answer this question.

I'd also recommend using `/etc/gitconfig` but that's just my personal opinion (though IIRC other maintainers shared that opinion in previous comments). 

> I'm personally uncomfortable patching git within a nixpkg (not philosophically, but as a newbie to nixpkgs and nixOS I'm not confident in the idiomatic or best way to do this), and it sounds like @primeos would prefer not to patch.

Yeah, I'd prefer to keep downstream patches to a minimum (i.e. only if there is a real need/demand).

> I'm looking for guidance on next steps here. I'm prepared to delete the osx credential handling bits and suggest "breaking change" wording for the changelog; but I'm not at all confident that this is the path that the maintainers would prefer. Can I get some direct feedback?

I cannot really answer that part as I'm not an Apple user (I don't understand the implications and I don't really care about it tbh). Might be best to discuss this with Darwin users (maybe `@NixOS/darwin-maintainers`) and notify all parties in #19459.
