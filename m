From: "MrTarantoga" <MrTarantoga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: RStudio quarto support version problem
Date: Sun, 02 Oct 2022 13:51:26 +0000
Message-ID: <194071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194071
X-GitHub-Login: MrTarantoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The pull request https://github.com/NixOS/nixpkgs/pull/186697 purpose was to enable quarto support of RStudio but the current version of RStudio does not support the newest version of quarto. It is not a good idea to create a backport only for RStudio, we should wait until RStudio create a functional support of quarto. 

### Steps to reproduce
Install RStudio and quarto and open a RStudio project and you will see following message:
![Bildschirmfoto vom 2022-10-02 15-47-00](https://user-images.githubusercontent.com/53876219/193457668-9593ea74-f611-4394-83f7-000060097b69.png)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194071
