From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enhancement: Build `tutanota-desktop` from tar or source
Date: Thu, 07 Oct 2021 21:13:36 +0000
Message-ID: <140899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140899
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Right now, `tutanota-desktop` can be built through its AppImage (offered on Tutanota's main web page). The main problem is that the provided URL does not contain any versions, so in case there is an update, Nix would not be able to retrieve it because of SHA mismatch.

Building it from the tar or the source would be the preferred methods (specially the latter). I will be in charge of getting that done (or if someone wants to do it or help me with it, it will be appreciated).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140899
