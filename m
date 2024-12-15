From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv fails with main: execvp(*argv, argv): No such file or directory
Date: Sun, 15 Dec 2024 19:11:13 +0000
Message-ID: <200721.c2544008267@nixpkgs.nixlore.dev>
In-Reply-To: <200721@nixpkgs.nixlore.dev>
References: <200721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200721#issuecomment-2544008267
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah frankly we should drop `chrootenv` completely in favor of `bubblewrap`...
