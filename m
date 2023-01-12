From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tensorboard: build with buildBazelPackage
Date: Thu, 12 Jan 2023 00:40:36 +0000
Message-ID: <210283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210283
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The comment in https://github.com/NixOS/nixpkgs/blob/28c94a90d128f76af48703ebc4ae4544d06ec12d/pkgs/development/python-modules/tensorboard/default.nix#L20-L22 references https://github.com/tensorflow/tensorboard/issues/719 as the reason for not using `buildBazelPackage`, but that issue has been resolved.

If it shouldn't use `buildBazelPackage` then the comment should be removed.

### Notify maintainers
@abbradar @veprbl

---
GitHub: https://github.com/NixOS/nixpkgs/issues/210283
