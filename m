From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ci: add no-channel check
Date: Sat, 16 Jan 2021 15:57:03 +0000
Message-ID: <109543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109543
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Somebody merged a change in `nixos-20.09`. See #109384

###### Proposal

This is a proposal to prevent such issues in the future.

1. Add a CI check that always fails, that contains an explanation.
2. Configure nixpkgs to require this CI status to pass on the protected branches.

Here is how the error looks like:

![image](https://user-images.githubusercontent.com/3248/104816792-2dbf4780-5815-11eb-891b-5194d501cda3.png)

And the branch protection change that would be put in place:
![image](https://user-images.githubusercontent.com/3248/104817006-788d8f00-5816-11eb-817a-a32cab8a3f04.png)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109543
base-commit: 703b378e34d1b6e9b8c2a028377fa064d9577106
