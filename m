From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] kdeApplications: Use latest qt515 by default
Date: Fri, 23 Oct 2020 05:54:25 +0000
Message-ID: <101369.c714930793@nixpkgs.nixlore.dev>
In-Reply-To: <101369@nixpkgs.nixlore.dev>
References: <101369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101369#issuecomment-714930793
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The list above was filtered from [the original ofborg eval gist](https://gist.githubusercontent.com/GrahamcOfBorg/851d243bb3123e5c5985f1ffcbf2c64c/raw/2977e56f16ed4da57f125099736af2198bcccfaa/Changed%2520Paths) with:

```
curl -Ls 'https://gist.githubusercontent.com/GrahamcOfBorg/851d243bb3123e5c5985f1ffcbf2c64c/raw/2977e56f16ed4da57f125099736af2198bcccfaa/Changed%2520Paths' | awk '{sub(/(libsForQt5.?.?|kde(Applications|Frameworks)|plasma5)\./, "", $2); print "   - [ ] "$2}' | sort -u | wlc```
