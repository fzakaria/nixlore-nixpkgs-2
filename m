From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Inaccurate "Manual configuration of HTTP-01 validation" documentation for NixOS 20.09
Date: Sun, 11 Oct 2020 20:38:18 +0000
Message-ID: <100276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100276
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS manual says

```
# /var/lib/acme/.challenges must be writable by the ACME user
# and readable by the Nginx user.
# By default, this is the case.
```

https://nixos.org/manual/nixos/unstable/index.html#module-security-acme-configuring

This no longer appears to be the default case in NixOS 20.09. I had to add the `nginx` user to the `acme` group.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100276
