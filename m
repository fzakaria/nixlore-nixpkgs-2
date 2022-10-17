From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webp backgrounds are broken in gnome 43
Date: Mon, 17 Oct 2022 14:22:37 +0000
Message-ID: <196428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196428
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
![image](https://user-images.githubusercontent.com/75130626/196201321-66cbf34a-fe80-41af-b4c6-724dee3e083a.png)

### Steps To Reproduce
Steps to reproduce the behavior:
1. upgrade to gnome 43, I am on 4428e23312933a196724da2df7ab78eb5e67a88e
2. go to the setting of background


### Additional context
@jtojnar says there are two options to fix this

- [packaging the loader](https://github.com/NixOS/nixpkgs/pull/152312) and manually fiddling with GDK_PIXBUF_FILE of gnome-shell (https://github.com/NixOS/nixpkgs/pull/153275 won’t make it to 22.11)
- reverting to older version of gnome-backgrounds

cc @NixOS/gnome

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196428
