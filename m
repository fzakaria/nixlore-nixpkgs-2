From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libproxy: Make JavaScript optional
Date: Sun, 13 Jun 2021 21:09:31 +0000
Message-ID: <126558.r682445215@nixpkgs.nixlore.dev>
In-Reply-To: <126558@nixpkgs.nixlore.dev>
References: <126558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126558#pullrequestreview-682445215
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

didn't test, but looks reasonable.

might also be worth noting that upstream seems to [disable mozjs by default](https://github.com/libproxy/libproxy/pull/139) nowadays. so maybe we should just switch to webkit (whichever iteration of it this needs) altogether.

also, libproxy, couchdb3 and mediatomb are the only 3 things keeping us from dropping spidermonkey_68, which is unsupported upstream.

Reviewed-by: ajs124 <ajs124@users.noreply.github.com>
