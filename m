From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unifi: lock down systemd settings
Date: Tue, 15 Dec 2020 07:22:31 +0000
Message-ID: <106951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106951
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The unifi controller has dropped a present in my `/tmp`:

```
-rwx------  1 unifi nogroup 67976 Dec 14 23:05 snappy-1.1.7-8329bc6e-9b3e-4e70-a0aa-6ee95c6b377b-libsnappyjava.so
```

Seeing as Unifi support has asked me about "temp", the "device tab", and my network topology, I'm not holding out on getting a good answer as to what it's doing.

Short of that, I'd like to prevent it from having any access anywhere except a single temp, non-executable location managed by systemd.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106951
