From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CEF needs an automatic update script
Date: Thu, 10 Jun 2021 17:38:30 +0000
Message-ID: <126510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126510
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just filed a [pull request](https://github.com/NixOS/nixpkgs/pull/126505) to update our version of CEF to fix a [crash in OBS](https://github.com/NixOS/nixpkgs/issues/126410). The previous version was released on 2019-07-27— that's almost 2 years! For a piece of software that's functionally a web browser, we certainly shouldn't be using an out-of-date version: web browsers have a massive attack surface and it's very important to keep them updated at all times. I don't have the time to work on this right at the moment, but it shouldn't be too difficult. There's a [JSON file](https://cef-builds.spotifycdn.com/index.json) containing metadata for every CEF release. All that should be necessary is to grab the latest stable version for the right platform. While we're at it, we could also consider building for i686 and AArch64.

Tagging @puffnfresh, the maintainer

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126510
