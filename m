From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_Krusader_2.7.2_=E2=86=92_2.8.0?=
Date: Tue, 14 Mar 2023 21:04:51 +0000
Message-ID: <221217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221217
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: [Krusader](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/file-managers/krusader/default.nix)
- Latest released version: 2.8.0
- Current version on the unstable channel: 2.7.2
- Current version on the stable/release channel: 2.7.2

- [✅] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+is%3Aopen+krusader)

**Notify maintainers**

@sander @turion

-----

Notes for maintainers:

1. Please tag this issue in your PR.

2. I tried to override the version but the build failed over not finding karchive. Might be a stable thing but since I don't use kde...

3. Double clicking archives / context menu "Browse Archive" never worked for me (zips... 7z... rar...). Adding insult to injury, disabling "Browse Archive as Folders" under Settings -> Archives doesn't help it's necessary to use context menu -> open with to handle archives with Krusader. Again, it might be fine under kde...

4. [Changelog](https://invent.kde.org/utilities/krusader/-/blob/master/ChangeLog)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221217
