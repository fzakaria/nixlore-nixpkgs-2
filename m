From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Our MultiMC build doesn't have keys to log into a Microsoft Account
Date: Sat, 06 Nov 2021 17:56:54 +0000
Message-ID: <144912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144912
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Our build of MultiMC cannot log in to any Microsoft (migrated) account due to lack of API keys from Azure. AFAIK we cannot provide the keys in our build safely since they are secrets and therefore will have to be public in Nix store.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch MultiMC
2. Try to log in
3. Observe the "Add Microsoft [account]" button grayed out

### Expected behavior
MultiMC from Nixpkgs can log in to Microsoft accounts.

### Additional context
We can package the official build of MultiMC which does contain API keys, by either patchelf-ing it or wrapping it in an FHS environment.

### Notify maintainers
@cleverca22 @starcraft66

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144912
