From: "dinkopehar" <dinkopehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Specifying multiple pythons results in collision
Date: Sun, 02 Oct 2022 15:34:23 +0000
Message-ID: <194090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194090
X-GitHub-Login: dinkopehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using home-manager to manage packages and I've stumbled upon Python collisions.
I'm trying to install multiple python versions (`python3.8`, `python3.9`, `python3.10`...) but they all have collision on below line:

https://github.com/NixOS/nixpkgs/blob/9cac45850280978a21a3eb67b15a18f34cbffa2d/pkgs/development/interpreters/python/cpython/default.nix#L402

I understand all these pythons try to make them as default one (_python3_), but is there a way to have multiple Python versions enabled, but as default, let's say `python3.10` ?

Thank you

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194090
