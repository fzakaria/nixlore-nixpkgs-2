From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Sun, 19 Mar 2023 11:27:34 +0000
Message-ID: <221229.c1475218048@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1475218048
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Glad that you found something that worked regarding the GL issue!

Regarding the warnings/logs/etc, I think most of those (the stuff like 'disable-features ConsolidatedMovementXY,WebPayments', etc) are from qt webkit, and not actually from anki itself.
I don't think anki uses those features.

> No version information available for component [tex]/noerrors

I think that one's real. anki has optional support for rendering latex, and I believe neither the previous version of nixpkg's anki had latex packaged for that, nor does this PR.

Since I don't think that's a new issue, I was planning to followup with a fix. I don't currently have any cards using latex, so I'd have to do a little more work to test any fix there, so I figured I'd put it off briefly.

If you see actual broken features, or know anki does use any of those, I'd be interested in knowing, but otherwise, it doesn't seem like a big deal to me to ignore qt's output there.
