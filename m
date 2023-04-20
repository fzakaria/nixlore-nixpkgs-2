From: "clairew" <clairew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Persist added wifi network in nix os minimal installer to installed os
Date: Thu, 20 Apr 2023 19:53:17 +0000
Message-ID: <227326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227326
X-GitHub-Login: clairew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hi after adding my wifi network in the minimal installer, when I boot the installed OS - I didn't have my wifi configuration copied over and on the installed os, I didn't have network manager installed and wasn't able to use wpa_cli. I also didn't have an ethernet cable with me at the moment. In order to get around this, I modified my configuration.nix file to install network manager, and reinstalled again. 

To a beginner, was unintuitive how I was able to add my wifi network in order to install nix os. And when I used my installation of nix os, I needed to add my wifi network again to be able to install any packages, and I wasn't able to add my wifi network because I didn't think of adding network manager ahead of time while installing. 

Would be nice to copy the added wifi network used in the installer to the installed OS. 


### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227326
