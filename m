From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Google API key used in Chromium (and Firefox) does not work
Date: Fri, 20 May 2022 12:14:07 +0000
Message-ID: <173758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173758
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Geolocation support via Google APIs is broken in both Chromium and Firefox source builds.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open chromium or firefox (the source builds)
2. Navigate to a site that requests geolocation (I use https://meshviewer.darmstadt.freifunk.net)
3. Request location (upper right corner)

### Expected behavior
The browser should find out where I am.

### Screenshots
n/a

### Additional context
- The key might be expired? It was added 9y ago in https://github.com/NixOS/nixpkgs/commit/3c60e2ec39b11353779518e39a1d4aad13193b99.
- https://www.chromium.org/developers/how-tos/api-keys/
- Migrating to the MLS API, and away from the Google API, in Firefox' `about:config` -> `geo.provider` made it work for me.

### Notify maintainers

@aszlig @primeos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173758
