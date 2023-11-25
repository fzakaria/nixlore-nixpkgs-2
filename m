From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/emacs: start emacs service with the graphical-session
Date: Sat, 25 Nov 2023 19:51:54 +0000
Message-ID: <246008.c1826407969@nixpkgs.nixlore.dev>
In-Reply-To: <246008@nixpkgs.nixlore.dev>
References: <246008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246008#issuecomment-1826407969
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> exists in stable too

Only for emacs29 (which is default since 23.11): it suddenly started requiring the daemon to be started in the same graphical environment as the client. Unless they haven't planned that and it _is_ a bug, the workaround might be enough
