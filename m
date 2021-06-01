From: "Melkor333" <Melkor333@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick6: 6.9.12-12 -> 6.9.12-14
Date: Tue, 01 Jun 2021 18:33:18 +0000
Message-ID: <125120.c852353831@nixpkgs.nixlore.dev>
In-Reply-To: <125120@nixpkgs.nixlore.dev>
References: <125120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125120#issuecomment-852353831
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle & @erictapen except for two CVE's all others are already fixed on version 6.9.12-12.

CVE-2021-20311 has been falsely claimed to only affect 7 (They changed the debian tracker from "not affected" to "unfixed" after I asked in the IRC chat about it: https://security-tracker.debian.org/tracker/CVE-2021-20311 ) and there is no patch atm.

For CVE-2021-20244 seems to exist a fix which Debian has for the stretch package, but I didn't see a simple link to it (could also be marked fixed because they wont fix it).

Not sure how often Imagemagick is updated but it might make sense to incorporate patches for those CVE's aswell (unless we decide to not care. It seems to be rather minor issues...)

Edit: Check the last comment on the ticket #124642 for more infos about those CVEs.
