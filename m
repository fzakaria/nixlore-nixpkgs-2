From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Is the users module's belief that wheel users are privileged enough to change passwords based on an unchecked assumption that sudo is enabled?
Date: Tue, 11 Aug 2020 03:20:11 +0000
Message-ID: <95130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95130
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/3a78bb222c585baf3a48740e1887e4fd71e7a35e/nixos/modules/config/users-groups.nix#L580-L584

Why are members of the `wheel` group necessarily considered privileged enough to change user account passwords (in this case, presumably by changing the NixOS configuration) or otherwise save users from being locked out of their accounts?  Is this assuming `security.sudo.enable = true` (which the code does not check), or am I just missing something?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95130
