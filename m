From: "plabadens" <plabadens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenGL not working in Proton
Date: Mon, 11 Jul 2022 12:03:54 +0000
Message-ID: <148483.c1180325903@nixpkgs.nixlore.dev>
In-Reply-To: <148483@nixpkgs.nixlore.dev>
References: <148483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148483#issuecomment-1180325903
X-GitHub-Login: plabadens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CDPR launcher requires OpenGL, even though the game itself doesn't. You can work around the launcher crashing by adding `--launcher-skip` to the Steam command line options, and that should start the game directly.
