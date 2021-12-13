From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] team-list: add bazel team
Date: Mon, 13 Dec 2021 12:57:05 +0000
Message-ID: <150529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150529
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(refactor)

We are going to set up a maintenance team for bazel & tools.

@kalbasit @avdv @ethercrow @uri-canva I invited you to the @NixOS/bazel group, if you want to join the maintenance team, this will give people the ability to ping the whole team. I am unable to add non-members of Nixos though.

This PR sets up a team within nixpkgs, so that the maintainer field in all bazel packages can mention that team (plus some extra maintainers via list concatenation). I only added @mboes to that list for now, since he is in the current maintainer lists.

I would add a bunch more people, please can you comment with `ok` if you want to be in the maintainer list, then I’d add you in this PR (you can always add or remove yourself later ofc).

- [x] @marsam 
- [ ] @kalbasit 
- [x] @uri-canva 
- [x] @mboes 
- [x] @avdv 
- [ ] @ethercrow 
- [x] @ylecornec

---
GitHub: https://github.com/NixOS/nixpkgs/pull/150529
base-commit: c9cf5729cf63b2e1b45b8a40833fb18cb8d4b8af
