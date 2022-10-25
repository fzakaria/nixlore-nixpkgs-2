From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-appservice-irc: 0.35.1 -> 0.36.0
Date: Tue, 25 Oct 2022 12:55:13 +0000
Message-ID: <197699.c1290509662@nixpkgs.nixlore.dev>
In-Reply-To: <197699@nixpkgs.nixlore.dev>
References: <197699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197699#issuecomment-1290509662
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `npm rebuild` step should be running the `build` script (which is all the `prepare` script does), though, should it not?

`npm rebuild` only touches dependencies as far as I know, and `npm install` is the only command that runs the `prepare` script.
