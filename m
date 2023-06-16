From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pr-template: Move contributor instructions to CONTRIBUTING.md
Date: Fri, 16 Jun 2023 15:46:52 +0000
Message-ID: <238019.c1594895802@nixpkgs.nixlore.dev>
In-Reply-To: <238019@nixpkgs.nixlore.dev>
References: <238019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238019#issuecomment-1594895802
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another draft, with placeholder phrasing, /* comments */, and without links


## Changes
- [ ] are made with CONTRIBUTING.md in mind
- [ ] include changes worth documenting /* feels redundant this close to contrib.md, but should be here somewhere */
- [ ] work /* intentionally unspecific, maybe "work at runtime" or "don't break the functionality of the binaries"? */
  - confirmed by doing:

### Description
- Move contributor instructions to CONTRIBUTING.md
- Use semantically valid H2 tags for level-2 headings.

## Ran (manually or in CI), as applicable:
- [ ] Package test(s) (`package-name.tests` and/or `checkPhase`)
- [ ] NixOS module test(s) (`nixosTests.affected-module` or `package-name.tests`)
- [ ] dependant packages (`nixpkgs-review`)

/*
`lib/tests` and `pkgs/test` seem esoteric enough that changes where those are relevant would have the contributor reading the docs and/or getting help from someone who knows about this stuff (contrib.md should still mention it)
In short, i never understood `lib/tests` and `pkgs/test` so don't feel like it's worth confusing most contributors with it
*/

### Ran on:
- Linux
  - [ ] x86-64
  - [ ] aarch64
- Darwin
  - [ ] x86-64
  - [ ] aarch64
  - [ ] with `sandbox = true`
