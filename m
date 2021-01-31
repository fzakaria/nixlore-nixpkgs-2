From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: regression in gnome shell ssh agent between 20.09 and unstable
Date: Sun, 31 Jan 2021 12:22:18 +0000
Message-ID: <111457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111457
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Previously an ssh-agent was started

**To Reproduce**

- Boot a 20.09 system to gnome-shell
- Try to use an ssh key
- Observe the following askpass program appearing
    
    ![image](https://user-images.githubusercontent.com/857308/106383536-a1f70f00-6401-11eb-9cb7-670cca83ee01.png)

- Observe that this key is stored in an agent
- Boot an `unstable-small` system to gnome-shell
- Observe that there is no agent running and `SSH_AUTH_SOCK` is not set

**Expected behavior**

This handy agent works

**Notify maintainers**

Not sure what program's responsible.

cc @NixOS/gnome

---
GitHub: https://github.com/NixOS/nixpkgs/issues/111457
