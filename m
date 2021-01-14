From: "Alexey-T" <Alexey-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CudaText pkg: disable 'gtk3'
Date: Thu, 14 Jan 2021 13:35:13 +0000
Message-ID: <109361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109361
X-GitHub-Login: Alexey-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
CudaText pkg has support for gtk2, gtk3, qt5.
Lazarus GTK3 is NOT ready! Any big app will be broken with gtk3 (crashes, paint bugs). 

https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/cudatext/default.nix#L27

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109361
