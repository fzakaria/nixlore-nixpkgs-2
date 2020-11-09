From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jellyfin: update breaking ffmpeg transcoding
Date: Mon, 09 Nov 2020 15:58:31 +0000
Message-ID: <103218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103218
X-GitHub-Login: spacekookie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

There is a problem with how jellyfin handles the ffmpeg path provided via the `--ffmpeg` cli option used by the nixos module, which means that updates to ffmpeg can break transcoding media.

I have reported the issue to upstream here: https://github.com/jellyfin/jellyfin/issues/4449.

Waiting for a fix from upstream is probably better than hacking around the issue in the jellyfin module, but I thought I'd report this to track the issue for nixos users specifically regardless.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103218
