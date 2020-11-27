From: "SamirHafez" <SamirHafez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] plex: Add an updateScript
Date: Fri, 27 Nov 2020 18:22:02 +0000
Message-ID: <105166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105166
X-GitHub-Login: SamirHafez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Plex has a JSON API endpoint with download links and checksums for the media server. These checksums are `sha1` so it's convenient to change the current `sha256` to match that `sha1`

###### Things done
- Use the Plex JSON API to fetch checksums
- Switch current `sha256` checksums with `sha1` versions
- Add an updateScript that sets version and checksums based on this JSON API

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105166
base-commit: c00959877fb06b09468562518b408acda886c79e
