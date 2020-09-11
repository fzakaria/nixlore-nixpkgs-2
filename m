From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Cannot_install_CouchDB_on_MacOS_because_Mozilla=E2=80=99s_S?= =?utf-8?q?piderMonkey_isn=E2=80=99t_available?=
Date: Fri, 11 Sep 2020 17:17:37 +0000
Message-ID: <91415.c691216262@nixpkgs.nixlore.dev>
In-Reply-To: <91415@nixpkgs.nixlore.dev>
References: <91415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91415#issuecomment-691216262
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

couchdb3 is now setup to use spidermonkey_68, so it should be possible/preferable to port the darwin support forward instead of back to 1.8.5.
