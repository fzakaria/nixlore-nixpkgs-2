From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nmap licensing has changed
Date: Fri, 27 Nov 2020 08:12:52 +0000
Message-ID: <105119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105119
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like nmap changed the licence with the 7.90 release from GPL-2 to NPSL (Nmap public source licence).

NPSL is "based" on GPL but adds some nasty things such as:
> Proprietary software companies wishing to use or incorporate Covered Software within their programs must contact Licensor to purchase a separate license

Which conflicts with the freedom 0:
> The freedom to run the program as you wish, for any purpose (freedom 0).

Discussions about this:
 - Debian: https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=972216
 - Gentoo: https://bugs.gentoo.org/749390
 - Upstream: https://github.com/nmap/nmap/issues/2199

The actual license file: https://svn.nmap.org/nmap/LICENSE

They also seem to bundle a GPL library, and their license doesn't seem to be GPL compatible.

#### Suggestion:
So we should probably add this new license at least. NPSL looks non-free to me.

Non-free is a good default until FSF or anyone has looked at it. We can always follow suit with what Debian does as well.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/105119
