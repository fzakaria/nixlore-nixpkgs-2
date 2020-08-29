From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Teamviewer never connects to its servers
Date: Sat, 29 Aug 2020 19:42:05 +0000
Message-ID: <96633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96633
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With current unstable: `nix-shell -I nixpkgs=channel:nixos-unstable -p teamviewer --pure`
Running reamviewer will leave it stuck complaining about needing to check your connection, or in the "connecting .." state.
I've had this issue for a while now and I'm only now getting around to filing it. I'm stumped. Does teamviewer work for anyone else?
![image](https://user-images.githubusercontent.com/47436522/91644846-4682b880-ea40-11ea-9380-76214c009fa3.png)

You can see the stdout in the image. Also the GUI doesn't show up unless I use `--pure`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96633
