From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: logseq added support for the logseq protocol (`logseq://`), we don't have a handler for it
Date: Sat, 09 Jul 2022 10:39:18 +0000
Message-ID: <179359.c1179521211@nixpkgs.nixlore.dev>
In-Reply-To: <179359@nixpkgs.nixlore.dev>
References: <179359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179359#issuecomment-1179521211
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My comment was probably wrong: it seems that it's enough to have a `MimeType=x-scheme-handler/logseq` line in the desktop file for xdg-open to pick it up, and upstream desktop file does not have that.
Same thing works fine for discord, for example, without explicitly touching things like `xdg.mime.defaultApplications`

See https://github.com/logseq/logseq/issues/4984
