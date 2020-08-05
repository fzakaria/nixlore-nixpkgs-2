From: "flavorjones" <flavorjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git: sysconfdir is "$out/etc" on Darwin, but "/etc" on all other platforms
Date: Wed, 05 Aug 2020 12:17:02 +0000
Message-ID: <93784.c669159351@nixpkgs.nixlore.dev>
In-Reply-To: <93784@nixpkgs.nixlore.dev>
References: <93784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93784#issuecomment-669159351
X-GitHub-Login: flavorjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be unreasonable to start using /etc/gitconfig and mention that people should add credential.helper=osxkeychain to there in the release notes?

One of the maintainers of the `git` package would have to weigh in on this, I think -- I can't answer this question.

> we would need to change the defaults in the program, as suggested in the previous paragraph.

I'm personally uncomfortable patching git within a nixpkg (not philosophically, but as a newbie to nixpkgs and nixOS I'm not confident in the idiomatic or best way to do this), and it sounds like @primeos would prefer not to patch.

I'm looking for guidance on next steps here. I'm prepared to delete the osx credential handling bits and suggest "breaking change" wording for the changelog; but I'm not at all confident that this is the path that the maintainers would prefer. Can I get some direct feedback?
