From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: disable static linking for Go packages
Date: Tue, 06 Sep 2022 21:20:57 +0000
Message-ID: <190034.c1238663034@nixpkgs.nixlore.dev>
In-Reply-To: <190034@nixpkgs.nixlore.dev>
References: <190034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190034#issuecomment-1238663034
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, I'm not exactly familiar with `pkgsStatic`, and if it utilizes `stdenv`, it probably won't work because for Go static/dynamic linking is defined by `-ldflags`.

You're right.  I thought it worked for Go programs but I just tested it and it seems like it doesn't.  So never mind. :)
