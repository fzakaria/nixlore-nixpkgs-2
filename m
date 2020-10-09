From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: make a test case just for login in gnome
Date: Fri, 09 Oct 2020 21:43:02 +0000
Message-ID: <100109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100109
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The two tests we have for gnome are basically gnome-terminal tests.
It logs in and launches gnome-terminal. Nothing more nothing less.
But there's a whole lot of other things we need to make sure work in gnome like:
- adding a user (I know ew, this is nixos but imperative users are still a thing.)
- login
- logout 
- switch user
- reboot
- more...? or various permutations of this

This is a test used in fedora for gnome (and also plasma) for login that could be used as a reference:
* https://pagure.io/fedora-qa/os-autoinst-distri-fedora/blob/master/f/tests/desktop_login.pm

I will also mention that we're lacking a lot of ability in the testing driver to do these things.

Links to gnome tests:
- https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/gnome3-xorg.nix
- https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/gnome3.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100109
