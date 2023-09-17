From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-4863 (libwebp heap buffer overflow) tracking
Date: Sun, 17 Sep 2023 23:59:46 +0000
Message-ID: <254798.c1722604390@nixpkgs.nixlore.dev>
In-Reply-To: <254798@nixpkgs.nixlore.dev>
References: <254798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254798#issuecomment-1722604390
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

High priority things that I think are still to be updated:

Chat apps / browsers / mail clients:
- fluffychat (uses vendored flutter < v3.13.4, cc @mkg20001 @gilice)
  - upstream has a commit in master which updates flutter to 3.13.4, but I don't think that's released yet.
- gitter (cc @colonelpanic8, upstream seems unmaintained anyway, should be removed?)
- mautrix-whatsapp (vendored via some Go dep, cc @vskilet @ma27 @chvp)
- signal-desktop-beta (cc @cmovcc who took care of Signal, can you maybe have a look?)
- threema-desktop (lib/threema/threema-web - is this even used? since we use nixpkgs electron, cc @WolfangAukang)
- tutanota-desktop (opt/tutanota-desktop/tutanota-desktop - similar to threema-desktop, also cc @WolfangAukang)
