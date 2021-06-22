From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: convert rel notes to CommonMark
Date: Tue, 22 Jun 2021 23:29:53 +0000
Message-ID: <127134.c866403663@nixpkgs.nixlore.dev>
In-Reply-To: <127134@nixpkgs.nixlore.dev>
References: <127134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127134#issuecomment-866403663
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite understand what to do after this has landed; there are now both `.md` files and `.xml` files for the same release notes checked into the repo:

```
$ git ls-files nixos/doc/manual/release-notes/ nixos/doc/manual/from_md       
nixos/doc/manual/from_md/README.md
nixos/doc/manual/from_md/administration/boot-problems.section.xml
nixos/doc/manual/from_md/configuration/abstractions.section.xml
nixos/doc/manual/from_md/contributing-to-this-manual.chapter.xml
nixos/doc/manual/from_md/development/assertions.section.xml
nixos/doc/manual/from_md/development/building-nixos.chapter.xml
nixos/doc/manual/from_md/release-notes/rl-1310.section.xml
nixos/doc/manual/from_md/release-notes/rl-1404.section.xml
nixos/doc/manual/from_md/release-notes/rl-1412.section.xml
nixos/doc/manual/from_md/release-notes/rl-1509.section.xml
nixos/doc/manual/from_md/release-notes/rl-1603.section.xml
nixos/doc/manual/from_md/release-notes/rl-1609.section.xml
nixos/doc/manual/from_md/release-notes/rl-1703.section.xml
nixos/doc/manual/from_md/release-notes/rl-1709.section.xml
nixos/doc/manual/from_md/release-notes/rl-1803.section.xml
nixos/doc/manual/from_md/release-notes/rl-1809.section.xml
nixos/doc/manual/from_md/release-notes/rl-1903.section.xml
nixos/doc/manual/from_md/release-notes/rl-1909.section.xml
nixos/doc/manual/from_md/release-notes/rl-2003.section.xml
nixos/doc/manual/from_md/release-notes/rl-2009.section.xml
nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
nixos/doc/manual/release-notes/release-notes.xml
nixos/doc/manual/release-notes/rl-1310.section.md
nixos/doc/manual/release-notes/rl-1404.section.md
nixos/doc/manual/release-notes/rl-1412.section.md
nixos/doc/manual/release-notes/rl-1509.section.md
nixos/doc/manual/release-notes/rl-1603.section.md
nixos/doc/manual/release-notes/rl-1609.section.md
nixos/doc/manual/release-notes/rl-1703.section.md
nixos/doc/manual/release-notes/rl-1709.section.md
nixos/doc/manual/release-notes/rl-1803.section.md
nixos/doc/manual/release-notes/rl-1809.section.md
nixos/doc/manual/release-notes/rl-1903.section.md
nixos/doc/manual/release-notes/rl-1909.section.md
nixos/doc/manual/release-notes/rl-2003.section.md
nixos/doc/manual/release-notes/rl-2009.section.md
nixos/doc/manual/release-notes/rl-2103.xml
nixos/doc/manual/release-notes/rl-2103.xml
nixos/doc/manual/release-notes/rl-2105.xml
nixos/doc/manual/release-notes/rl-2111.section.md
```

This includes the 21.11 release notes.

If I make a new release notes entry, do I need to edit (or generate and check in) both `.md` and `.xml`?
