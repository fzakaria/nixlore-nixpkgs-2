From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: We need a better solution for declarative wifi networks
Date: Wed, 03 Aug 2022 16:10:18 +0000
Message-ID: <185032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185032
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm losing my mind with wpa_supplicant just dumping every dynamic wireless network the second my laptop goes to sleep and resumes. I don't understand why we can't have dynamic + static entries working with wpa_supplicant.

Short of that, maybe we should patch NetworkManager so that it can read secrets from plaintext so users can use sops-nix to just place files that it can directly consume from a secondary "static" location?

I don't know, but the weekly activity of asking the coffee shop for the wifi password for the 10th time is getting old.

### Steps To Reproduce
Steps to reproduce the behavior:
1. use wpa_supplicant with declarative networks
2. go to a coffee shop and get on the wifi
3. close and reopen your laptop, your wifi connection and password are gone

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185032
