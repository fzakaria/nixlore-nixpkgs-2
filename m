From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] convert some varlists in option docs to MD
Date: Tue, 19 Jul 2022 14:59:41 +0000
Message-ID: <182098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182098
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

this is an effort towards figuring out how we want to render what are now varlists in MD option docs. converting them to regular lists of the form `- var{, var}: description` seems good enough for our purposes, renders very similar in the manual and manpages, and can be done without introducing more MD extensions.

tried to run this through #179457, but that failed badly. so here's two manual screenshots of before and after instead.

**before**
![image](https://user-images.githubusercontent.com/82953136/179781873-6d5cae43-c2c0-4c49-bb7a-f223ba6c8802.png)
**after**
![image](https://user-images.githubusercontent.com/82953136/179781960-3256f8f9-fb9e-4f42-99d8-cad57e376d1e.png)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182098
base-commit: d57f20b903c801b9325aea6279a4d61d19368fb0
