From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nextcloud26: init at 26.0.0beta1"
Date: Sat, 28 Jan 2023 21:02:52 +0000
Message-ID: <213227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#212912

We don't want to track beta release unless there is a strong reason. They cause extra work for us, don't work well with our stable release process and especially for nextcloud you cannot downgrade that easily.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/213227
base-commit: f69c8b761a683940edeed0c23da1a5b8bd50bed3
