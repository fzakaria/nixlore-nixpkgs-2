From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud: restrict web server support to nginx; stop sharing nginx user/group; improve setup service
Date: Sun, 26 Jul 2020 23:05:32 +0000
Message-ID: <93584.c664051885@nixpkgs.nixlore.dev>
In-Reply-To: <93584@nixpkgs.nixlore.dev>
References: <93584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93584#issuecomment-664051885
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DavHau by having a configurable web server user in this module it seems we're just circling back around to https://github.com/NixOS/nixpkgs/issues/93070.

@Ma27 I suggest we remove the `nginx.enable` option entirely and just take it as a given: this module is for `nginx` only.
