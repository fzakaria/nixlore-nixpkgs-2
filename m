From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: steamcmd shouldn't depend on X & GUI apps.
Date: Thu, 07 Jul 2022 21:36:36 +0000
Message-ID: <180591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180591
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
steamcmd depends on stream-run which depends on a huge list of GUI only apps and libraries.

### Expected behavior
steamcmd is a cli app mostly for setting up dedicated servers, so many of these dependencies are just bloat, especially on a space limited VPS.

@hrdinka @abbradar @tadfisher @jonringer @Atemu

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180591
