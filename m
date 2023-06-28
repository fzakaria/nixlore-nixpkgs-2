From: "fernsehmuell" <fernsehmuell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: reaper (digital audio workstation) can't export using ffmpeg in nixos 23.05 anymore, due to wrong ffmpeg version
Date: Wed, 28 Jun 2023 07:40:09 +0000
Message-ID: <240294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240294
X-GitHub-Login: fernsehmuell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
reaper can't export video (wrong ffmpeg version) in nixos 23.05

### Steps To Reproduce
Steps to reproduce the behavior:
1. install the package reaper
2. File -> Render
3. Format: "Video (ffmpeg/libav encoder)" is missing

### Expected behavior
There should be an option in the list where you can use ffmpeg as encoder

### Additional context
If you override the ffmpeg dependency with:
(reaper.override { ffmpeg = pkgs.ffmpeg_4-full; }) then it works.

### Notify maintainers
@jfrankenau @ilian @orivej @uniquepointer @viraptor

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240294
