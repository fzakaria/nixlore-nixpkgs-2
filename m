From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 20.09 Timeline
Date: Sat, 15 Aug 2020 21:15:07 +0000
Message-ID: <95535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95535
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current timeline for the 20.09 release (subject to change):

 7 Sept  - Branch-off https://github.com/NixOS/nixpkgs/commit/0cebf41b6683bb13ce2b77bcb6ab1334477b5b29
 8 Sept - ZHF #97479
24 Sept  - "Beta" release
26 Oct - End of ZHF period
27 Oct - 20.09 release

### Goals:
 - release in september :smile: 

#### Definitions:
- branch-off:
  - `release-20.09`, `nixpkgs-20.09`, `nixos-20.09` branches will be created along with related infrastructure (hydra, channels, etc).
- Zero Hydra Failures (ZHF):
  - Period in which stabilization is done to ensure everything is "green as possible", and minimize failures being part of the release.
- "Beta" Release:
  - Have release candidates available for people to tests scenarios
- End of ZHF:
  - A script will be ran to mark all failing builds as broken. Broken packages can still be fixed at anytime through backport process.

### Changes from last year
The "Beta" release is delayed a week. There's going to be a lot of work done to get all of the release channels in place and ZHF stabilization. Felt like that could be a task which could be postponed, especially seeing as it would benefit from the extra stabilization during ZHF

Last year, the branch-off date was in the mid-september, but this gives little time for ZHF and quality assurance. I believe having another week for ZHF + "Beta" release will help with the timeline.

### Feature Freeze discussion: #95475

cc @worldofpeace

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95535
