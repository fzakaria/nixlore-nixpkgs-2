From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wlroots_0_16: init at 0.16
Date: Thu, 17 Nov 2022 21:11:54 +0000
Message-ID: <201453.c1319211950@nixpkgs.nixlore.dev>
In-Reply-To: <201453@nixpkgs.nixlore.dev>
References: <201453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201453#issuecomment-1319211950
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem with that approach is that even if we decide to revert the deduple commit, things would still break due to 0.16, so in this case it's really a case of all or nothing.

Yes, I'm aware of that. My reasoning is that the de-duplication/merging is logically independent of adding a new wlroots version plus it would be a refactoring without the rest of the changes (so it would also be easier to verify and make the diff cleaner). It's also acceptable if you put everything into one big commit but (at least IMO) two commits would be better/cleaner (one could(/should?) even argue for a third commit for the fnott change, which I definitely wouldn't mind, but that change is at least related to the introduction of wlroots 0.16).
