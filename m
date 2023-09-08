From: "SoniEx2" <SoniEx2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Headless qtbase
Date: Fri, 08 Sep 2023 01:53:22 +0000
Message-ID: <253932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253932
X-GitHub-Login: SoniEx2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
(Not *exactly* a "bug" but "bug" seemed like the best template for this...) Currently qtbase requires X11 and other GUI-related stuff and it cannot ever be turned off.

### Steps To Reproduce
1. Install any headless software that requires qtbase (e.g. quasselcore)
2. Find that it pulls in half a desktop
3. Attempt to override it
4. Find that you cannot

### Expected behavior
We would appreciate if settings like `-DUSE_X11` were overridable so that it doesn't have to.

### Screenshots
N/A

### Additional context
It's a bit of a pain that it has to pull in so much stuff, at least on a headless system. Tho not sure having to build it would be much better...

### Notify maintainers

@qknight @ttuegel @periklis @bkchr

### Metadata
N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253932
