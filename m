From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: manual: How to link to a NixOS option with a star / asterisk?
Date: Fri, 30 Apr 2021 21:20:06 +0000
Message-ID: <121328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121328
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to write a release notes entry linking to an option like
```
networking.wireguard.interfaces.<name>.peers.*.publicKey
```
How do I do that?

I kow that `<name>` becomes `_name`, e.g. in
```xml
<link linkend="opt-networking.interfaces._name_.ipv4.addresses">networking.interfaces.eth0.ipv4.addresses</link>
```
but how to do it for `.*.`?

The current manual at https://nixos.org/manual/nixos/stable/ does not seem to have any existing occurrence.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121328
