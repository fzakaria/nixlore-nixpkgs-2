From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/wpa_supplicant: add safe secret handling
Date: Wed, 18 Aug 2021 08:04:44 +0000
Message-ID: <134618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134618
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Possible solution of #87829.

###### Things done

- [x] Tested variable interpolation works
- [x] Tested the permissions of `/run/wpa_supplicant/wpa_supplicant.conf` are safe
- [x] Add release note
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/134618
base-commit: 42d7abfe9cb723757a758e55970d75668a161ef5
