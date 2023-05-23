From: "ptman" <ptman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/azure-new: Fix small issues with scripts
Date: Tue, 23 May 2023 12:37:07 +0000
Message-ID: <233613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233613
X-GitHub-Login: ptman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

I had some problems creating azure vm images using the azure-new scripts. Here are some fixes.

- Fixed #39523
- Used variable instead of hardcoding in more places
- Azure wants ssh-rsa format SSH public keys
- Fixed deprecation
- Updated system.stateVersion

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested on azure
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/233613
base-commit: 226be8a519e18880e5ddf218368780748f6d6677
