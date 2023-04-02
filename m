From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_python310Packages.tensorflow_2.10.1_=E2=86=92_2?= =?utf-8?q?.12.0?=
Date: Sun, 02 Apr 2023 11:23:46 +0000
Message-ID: <224353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224353
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: python3Packages.tensorflow
- Latest released version: 2.12.0

- Current version on the unstable channel: 2.10.1
- Current version on the stable/release channel: 2.10.1

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

Look, I know it's total Bazel, but we need to update our tensorflow; @mweinelt also points out there are 19CVEs that would be addressed by the update (tf marked insecure in https://github.com/NixOS/nixpkgs/pull/224436). I have not managed to allocate time for this myself yet, so I'm making a tracking issue for now instead. I'm also pinging our potential heroes:

CC @NixOS/cuda-maintainers because we don't want to be left without tensorflow

Declared package maintainers:
~~CC @jyp~~
CC @abbradar

Recent committers from the git blame:
CC @veprbl
CC @symphorien
CC @Stunkymonkey
CC @tricktron
CC @Artturin

-----

Note for maintainers: Please tag this issue in your PR.

---

**Updates**

EDIT 2023-04-06: https://github.com/NixOS/nixpkgs/pull/224846 can be merged faster and should address the CVEs
EDIT 2023-04-21: https://github.com/NixOS/nixpkgs/pull/224846 has been merged and backported, so CVEs are not an issue anymore. Kudos to @ risicle!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224353
