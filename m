From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] texinfo: apply gnulib patch only to version 6.7
Date: Fri, 21 Apr 2023 17:49:08 +0000
Message-ID: <227471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227471
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Apparently the version of gnulib which is problematic for IEEE-standard long doubles on PowerPC only shipped with texinfo version 6.7.  I have verified that versions 6.5 and 6.8 build without the patch.

###### Things done

- Built on platform(s)
  - [x] powerpc64le-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/227471
base-commit: c48cadfff9a2c90e9779ba4f142c7de11705de74
