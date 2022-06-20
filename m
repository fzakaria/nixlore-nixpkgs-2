From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vconsole setup fails in systemd initrd
Date: Mon, 20 Jun 2022 15:18:45 +0000
Message-ID: <178340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178340
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `boot.initrd.systemd.enable = true;` and `console.earlySetup = true;`, I still have to type my LUKS passphrase in qwerty. The logs say this:

```
systemd-udevd[176]: vtcon0: Process '/nix/store/09iq39jicajnvf3305176rj1pghgyn0i-systemd-stage-1-250.4/lib/systemd/systemd-vconsole-setup' failed with exit code 1.
```

but not much else apparently.

The vconsole is set up fine by the time I get a login prompt.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/178340
