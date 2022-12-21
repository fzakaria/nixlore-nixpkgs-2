From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fzf: wrap 'perl' in scripts with LOCALE_ARCHIVE
Date: Wed, 21 Dec 2022 09:14:40 +0000
Message-ID: <207078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207078
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, using commands like `ctrl+r` on non-NixOS to do history search result in the usual "warning: falling back to C locale" that we've all seen. This confirmed fixed it for me on an Ubuntu 22.04 VM.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/207078
base-commit: 0776b54a89aaac95fc9881b37ad061bf07b29c60
