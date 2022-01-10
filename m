From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: throw vs assert in packages
Date: Mon, 10 Jan 2022 15:09:18 +0000
Message-ID: <154292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154292
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I feel like we are moving in two different directions here, and we should standardize on one of them.

https://github.com/NixOS/nixpkgs/blob/92b09d4735639fa4ee7fb550aa9e48b64d3e0d88/pkgs/tools/networking/connman/connman.nix#L52-L53

^ this was the way most packages wrote assertions so far, and `lib.asserts` was just a slight improvement over `assert`.

The new approach is different and diverges from the previous best practice.

_Originally posted by @Profpatsch in https://github.com/NixOS/nixpkgs/issues/153740#issuecomment-1008961355_

cc @roberth

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154292
