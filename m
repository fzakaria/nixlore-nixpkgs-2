From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ion: fix build on darwin
Date: Mon, 30 Nov 2020 12:36:31 +0000
Message-ID: <105395.c735760723@nixpkgs.nixlore.dev>
In-Reply-To: <105395@nixpkgs.nixlore.dev>
References: <105395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105395#issuecomment-735760723
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wild guess: Maybe it wants a valid `$HOME`? Try `export HOME=$TMPDIR` before running the test.
