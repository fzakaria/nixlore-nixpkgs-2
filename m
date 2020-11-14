From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] eduke32: 20190330 -> 20200907
Date: Sat, 14 Nov 2020 10:58:11 +0000
Message-ID: <103797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103797
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update eduke32 to latest version.  I've had to add alsaLib to
buildInputs, but I assume the system provides it at runtime, so
there's no need to make it a full runtime dependency.  To make sure,
I've tried to run the game after nix-collect-garbage, and it worked.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103797
base-commit: b2f6ec28fe7217e6b5127308cbee0746607efc67
