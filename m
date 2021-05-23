From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: make `-l` overridable
Date: Sun, 23 May 2021 15:31:56 +0000
Message-ID: <124166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124166
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The default usage of `-l` set to `cores` makes building on my system slow, as it usually has a load of 2 or 3, so `make` will not start more than one or two builds, despite the fact that there are more than 2 cores idle, as the load probably is due to IO wait.

Therefore it would be nice to be able to deactivate `-l` without individually overriding individual derivations or disabling its usage completely in builds.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124166
