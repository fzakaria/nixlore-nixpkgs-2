From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keycloak service is broken in recent nixpkgs
Date: Wed, 25 Aug 2021 21:27:31 +0000
Message-ID: <135313.c905888061@nixpkgs.nixlore.dev>
In-Reply-To: <135313@nixpkgs.nixlore.dev>
References: <135313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135313#issuecomment-905888061
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @talyz and @mohe2015 for all your great help. I'm sorry for misattributing the problem, and I appreciate your patience while we got to the root cause here. This is the first time I've been bitten by a `systemVersion` upgrade in several years of using NixOS, but going forward I'll pay more careful attention to it.

I'll close this issue now.

One small tangent, while I've got your attention. After this successful Keycloak 15 upgrade, I'm still getting errors like the ones shown here in the logs I posted earlier: https://gist.github.com/dhess/8a50e967a0d6a43f36acbc05f27cbc36#file-keycloak-15-upgrade-logs-L184

Does either of you have any clue what's going on with that, and how I can fix it? It doesn't appear to affect the functionality of my Keycloak instance and, as I mentioned earlier, I've it in the logs in the past after Keycloak version updates, so it seems harmless, but it's a bit worrisome, nonetheless.
