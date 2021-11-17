From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: YouTube tab crashes in recent Firefox (nixpkgs build only)
Date: Wed, 17 Nov 2021 12:14:39 +0000
Message-ID: <146382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146382
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

YouTube tabs reliably crash within a few minutes on nixpkgs-built firefox

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open firefox from latest `nixos-unstable` (NixOS/nixpkgs@931ab058daa)
2. Go to some youtube user's video list
3. Scroll up and down for a bit

### Additional context
This doesn't happen with my previous env (using firefox 92.0.1, I *think* NixOS/nixpkgs@31ffc50c571 but I haven't confirmed), nor with `firefox-bin`. It does happen with `firefox-esr`.

Also, the `about:crashes` page is not available on the nixpkgs-built firefox.

### Notify maintainers

@edolstra @lovesegfault @mweinelt

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146382
