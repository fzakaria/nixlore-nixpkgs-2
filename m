From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minecraftServers questions/feedback
Date: Wed, 02 Mar 2022 05:27:47 +0000
Message-ID: <162456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162456
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `minecraftServers` package set was introduced in #150197, and since then I've been working on [jyooru/nix-minecraft-servers](https://github.com/jyooru/nix-minecraft-servers). I now have packages for paper, purpur, vanilla, velocity and waterfall, and each package is generated using some JSON that is automatically updated (jyooru/nix-minecraft-servers#58 for example).

I would now like to add some of these packages back into nixpkgs and also automatically update them here too.

I would like some feedback from the nixpkgs community on how this should be done:

- what versions should be included in nixpkgs? Right now all minor (1.17, 1.16, ...) versions are available. I think this is fine, but should I do the same for the other Minecraft servers?
- when/how often should they an automated PR be created? I think weekly is fine.

---

cc @tomberek as you were interested in this flake

Also not sure what labels I should be adding to this issue, so please add the correct ones if I got them wrong.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162456
