From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minecraft-launcher: Authentification with Microsoft account is imposible
Date: Sun, 21 Mar 2021 21:02:14 +0000
Message-ID: <117143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117143
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When we want to log in with a Microsoft account, after authenticating with Microsoft the "let's go" button remains inactive and we cannot continue authenticating on the application.
```
[0321/215708.450532:INFO:CONSOLE(1)] "Uncaught SyntaxError: Invalid regular expression: /^/client/(?<version>[^/\s]+)/(?<clientId>[^/\s]+)/view/(?<pageName>[^/\s]+.html)$/: Invalid group", source: https://sisu.xboxlive.com/client/v14/00000000402b5328/shared/index.bundle.js (1)
```
![2021-03-21-220128_534x699_scrot](https://user-images.githubusercontent.com/1078530/111920757-0d1fa200-8a91-11eb-9ad3-2ca104678aa8.png)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/117143
