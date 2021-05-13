From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/signal-desktop: test if the SQLite DB is (un)encrypted
Date: Thu, 13 May 2021 19:22:55 +0000
Message-ID: <122627.c840779044@nixpkgs.nixlore.dev>
In-Reply-To: <122627@nixpkgs.nixlore.dev>
References: <122627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122627#issuecomment-840779044
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've repurposed this to test if the DB is unencrypted so that it'll hopefully help us to avoid data loss for users.
We can easily change/fix the test once we've figured out #117555.

@ofborg test signal-desktop
