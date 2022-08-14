From: "thecalcc" <thecalcc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bcrypt-3.2.0 not supported for interpreter python2.7
Date: Sun, 14 Aug 2022 12:23:36 +0000
Message-ID: <186645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186645
X-GitHub-Login: thecalcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After trying to install [syncthing-gtk](https://search.nixos.org/packages?channel=22.05&show=syncthing-gtk&from=0&size=50&sort=relevance&type=packages&query=syncthing) I reloaded my config with `sudo nixos-rebuild switch` and the following error showed. 
![image](https://user-images.githubusercontent.com/45574768/184536616-9c6bb56c-ef9a-471a-b935-1f7b9fe8062b.png)

Here is a version with `--show-trace` enabled. I'm guessing that there's a problem with the package itself but since I'm new to NixOS I thought I'd put this here. 

![image](https://user-images.githubusercontent.com/45574768/184536656-0feb89bd-2e58-408c-ad3c-4ffe792c9625.png)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186645
