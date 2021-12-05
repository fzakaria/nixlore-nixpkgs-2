From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-21.11` doesn't update, even though `tested` succeeded
Date: Sun, 05 Dec 2021 14:00:28 +0000
Message-ID: <148710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148710
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `nixos-21.11` channel seems to be stuck for reasons I don't understand. Eval [1727706](https://hydra.nixos.org/eval/1727706) is finished and the `tested` job succeeded. Still there is no update to `nixos-21.11`.

One detail adding to the situation is that https://github.com/NixOS/nixpkgs/pull/148228 didn't reach the channel yet, which we might want to happen as soon as possible.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148710
