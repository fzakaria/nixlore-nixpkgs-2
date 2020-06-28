From: "emilysnow2477" <emilysnow2477@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.searx.enable throws a werkzeug.contrib error in unstable
Date: Sun, 28 Jun 2020 19:34:01 +0000
Message-ID: <91739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91739
X-GitHub-Login: emilysnow2477
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce: 
1) Set `services.searx.enable` to true.
2) `doas nixos-rebuild switch`

It also seems to happen when using `nix-shell -p searx`. 

Version: `20.09pre231796.22a81aa5fc1 (Nightingale)`
Kernel: 5.7.4
Architecture: x86_64
Pastebin: http://ix.io/2qqP

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91739
