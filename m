From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/self-deploy: startAt option seems to be unused
Date: Wed, 02 Feb 2022 18:39:08 +0000
Message-ID: <157879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157879
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The [self-deploy](https://github.com/NixOS/nixpkgs/blob/16658b7fe912554fe8880d00ed9fbdb15fd2cfe2/nixos/modules/services/system/self-deploy.nix) module has a `startAt` option which is presumably intended to be passed through as `systemd.services.self-deploy.startAt`.

However, this option's value seems to be unused. I searched through other modules to see if something references it, but it doesn't look like it. If there's actually some way in which this is being consumed, that would also be interesting to know.

### Expected behavior

`systemd.services.self-deploy.startAt`  should be set to the value of `services.self-deploy.startAt`. I'd fix it now, but I have to go to a shop before it closes.

cc @lambdadog

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157879
