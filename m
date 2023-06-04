From: "JasonWoof" <JasonWoof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] environment.shellAliases: document default
Date: Sun, 04 Jun 2023 00:19:58 +0000
Message-ID: <235865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235865
X-GitHub-Login: JasonWoof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

After upgrading to NixOS my `~/bin/l` no longer worked, so I went digging around for where the shell alias `l` came from.

Seems like it comes from `environment.shellAliases`. It would have been easier to tell if it was documented as the default for this option. I hope that this patch is the best way to add that documentation, so it shows up at:

https://search.nixos.org/options?channel=23.05&show=environment.shellAliases&from=0&size=50&sort=relevance&type=packages&query=environment.shellAliases


I don't know how to build this. I'm hoping it's possible for people like me who are newer to nixos to submit documentation updates without figuring out how to build stuff.

That said, if you tell me exactly how to build/test this, I'll probably do that.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/235865
base-commit: dd4982554e18b936790da07c4ea2db7c7600f283
