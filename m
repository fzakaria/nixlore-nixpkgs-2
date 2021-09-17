From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] element-desktop: build native modules
Date: Fri, 17 Sep 2021 06:52:14 +0000
Message-ID: <132633.c921544973@nixpkgs.nixlore.dev>
In-Reply-To: <132633@nixpkgs.nixlore.dev>
References: <132633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132633#issuecomment-921544973
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It didn’t work either (got the same error). I tried doing that, but my homeserver requires SAML auth, so it’s possible that after completing the authentication, when the browser opens the link in the app, it uses the browser environment, which doesn’t have the overridden HOME variable?

I also tried moving the ~/.config/Element and ~/.config/Riot directories, but it didn’t work either (same error). I’ve also tried resetting the message search index (by clicking the Reset button), but it only resulted in a spinner spinning indefinitely.
