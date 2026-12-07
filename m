From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fontconfig 2.13 without recent patches makes parts of Emacs unusable
Date: Mon, 07 Dec 2026 19:13:19 +0000
Message-ID: <101813.c7493282325@nixpkgs.nixlore.dev>
In-Reply-To: <101813@nixpkgs.nixlore.dev>
References: <101813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101813#issuecomment-7493282325
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by #103779: `AdobeBlank-Regular.ttf`, identified in this thread as the cause of the slow font matching, moved out of `google-fonts` into `google-fonts.adobeBlank`.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
