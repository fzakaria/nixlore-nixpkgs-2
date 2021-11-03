From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BespokeSynth: can't load or save files
Date: Wed, 03 Nov 2021 00:00:25 +0000
Message-ID: <144310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144310
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

It's impossible to save or load files in BespokeSynth. Apparently, zenity or kdialog may be necessary as a dependency, not sure if it's enough (I'm actually not sure it's enough => maybe upgrade, people on discord said that the currently used version is missing important fixes, and recommend upgrading to HEAD, until 1.1 is officially released. Also, HEAD is using JUCE 6.1).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Load BespokeSynth. Try to click on "save as". Nothing happens. Try to click on "load", nothing happens.

Also, it's not possible to load a file using the command line as it may not work on 1.0 but should work on master.
### Notify maintainers

@astro

## Additional information

In theory, if zenity/kdialog is not installed, a default JUCE fallback should be used... but apparently it's not working either https://github.com/BespokeSynth/BespokeSynth/issues/537 Also, after talking with the maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144310
