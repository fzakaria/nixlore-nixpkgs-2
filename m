From: "dae" <dae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ankisyncd-rs: add package for anki-sync-server-rs
Date: Mon, 11 Sep 2023 06:11:45 +0000
Message-ID: <224366.c1713229237@nixpkgs.nixlore.dev>
In-Reply-To: <224366@nixpkgs.nixlore.dev>
References: <224366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224366#issuecomment-1713229237
X-GitHub-Login: dae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typically, a newer server will work with older clients, but newer clients will not work with an older server. The change I was referring to is https://github.com/ankitects/anki/pull/2647.

I'm afraid I'm [not keen](https://docs.ankiweb.net/sync-server.html#contributing-changes) on adding a dependency on SQLite. But one of the issues raised above has been addressed - since 2.1.66, the built-in sync server can be built [without Python](https://docs.ankiweb.net/sync-server.html#with-cargo).
