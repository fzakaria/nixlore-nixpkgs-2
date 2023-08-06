From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pleroma: 2.5.2 -> 2.5.4
Date: Sun, 06 Aug 2023 10:18:50 +0000
Message-ID: <247422.c1666804067@nixpkgs.nixlore.dev>
In-Reply-To: <247422@nixpkgs.nixlore.dev>
References: <247422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247422#issuecomment-1666804067
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a toot-related bug. There's a weird interaction between their new "entity" type magic and this new Pleroma version. For some reason, toot end up considering the AP status ts to be a `date` instead of a `datetime`. I need a bit more time to wrap my head around this Python type reflection magic. Keep you posted.

I realize I did not stated the obvious: thanks for the bump <3
