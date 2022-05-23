From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: add --specialization option to nixos-rebuild
Date: Mon, 23 May 2022 02:27:16 +0000
Message-ID: <174065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174065
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now `nixos-rebuild` cannot switch to a specific specialization, so I have to do following to switch to specialization named `foo`:

```
nixos-rebuild build && ./result/specialisation/foo/bin/switch-to-configuration test && nixos-rebuild boot
```
I'm expecting for a `--specialization` option like:

```
nixos-rebuild --specialization foo switch
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174065
