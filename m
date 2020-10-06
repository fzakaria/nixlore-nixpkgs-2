From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 93: firefox-78.3.0esr: 17 advisories [8.8]
Date: Tue, 06 Oct 2020 22:23:40 +0000
Message-ID: <99757.c704584863@nixpkgs.nixlore.dev>
In-Reply-To: <99757@nixpkgs.nixlore.dev>
References: <99757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99757#issuecomment-704584863
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the CVE database is not entirely correct for these entries.

[MFSA202-31](https://www.mozilla.org/en-US/security/advisories/mfsa2020-32/) fixed these in 78.1.0esr:
- CVE-2020-15652: Potential leak of redirect targets when loading scripts in a worker
- CVE-2020-6514: WebRTC data channel leaks internal address to peer
- CVE-2020-15655: Extension APIs could be used to bypass Same-Origin Policy
- CVE-2020-15653: Bypassing iframe sandbox when allowing popups
- CVE-2020-6463: Use-after-free in ANGLE gl::Texture::onUnbindAsSamplerTexture
- CVE-2020-15656: Type confusion for special arguments in IonMonkey
- CVE-2020-15658: Overriding file type when saving to disk
- CVE-2020-15657: DLL hijacking due to incorrect loading path
- CVE-2020-15654: Custom cursor can overlay user interface
- CVE-2020-15659: Memory safety bugs fixed in Firefox 79 and Firefox ESR 78.1

I'll mark these as done above as they seem to be false-positives.
