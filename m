From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riot-{web,desktop}: throw an error to use element-web
Date: Mon, 27 Jul 2020 10:51:53 +0000
Message-ID: <93774.c664315948@nixpkgs.nixlore.dev>
In-Reply-To: <93774@nixpkgs.nixlore.dev>
References: <93774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93774#issuecomment-664315948
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace I'd like to avoid confusion by people who mistake `riot` with `element`. And in this case, it can be mostly fixed by a single `s/riot/element/g`. The entire application has been rebranded and some feature-flags were removed as those are available by default.

> Plus, these lists are not being reliably cleaned up before release.

I'm well-aware that the current situation isn't perfect. However those aliases are usually prefixed with a comment mentioning the release where those can be dropped, so at least that's documented an no-one has to e.g. check all aliases in question manually.
