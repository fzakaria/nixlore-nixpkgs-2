From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetrd: init at 1.0.4
Date: Wed, 29 Dec 2021 22:16:17 +0000
Message-ID: <146795.c1002795606@nixpkgs.nixlore.dev>
In-Reply-To: <146795@nixpkgs.nixlore.dev>
References: <146795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146795#issuecomment-1002795606
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @aanderse, LGTM yes, though I am unable to test (`tetrd` segfaults on my computer as I reported earlier).

IIRC, you used ``opt/Tetrd/tetrd``, it shouldn't segfault if you do ``opt/Tetrd/bin/tetrd``, which is what the service is using.
``opt/Tetrd/tetrd`` is the gui/client used when signed in on a graphical environment.
