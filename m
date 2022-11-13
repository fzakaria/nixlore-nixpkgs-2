From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: Package bumps should reference release notes
Date: Sun, 13 Nov 2022 12:31:58 +0000
Message-ID: <200922.r1178234023@nixpkgs.nixlore.dev>
In-Reply-To: <200922@nixpkgs.nixlore.dev>
References: <200922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200922#pullrequestreview-1178234023
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some suggestions:

- For simple version updates/upgrades, the ones that merely changes version and checksum, a one-line commit and a link to the changelog (when possible - some projects do not have changelog files) should suffice.
- Things that change the whole logic of Nix expression - such like "the build system changed from autotools to meson" - should be included in the commit messages.
