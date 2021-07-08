From: "oceileachair" <oceileachair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package npm separately, or allow override in nodejs packages
Date: Thu, 08 Jul 2021 10:22:52 +0000
Message-ID: <129632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129632
X-GitHub-Login: oceileachair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Package npm separately, or allow override in nodejs packages**
Apologies if this is easily possible via configuration (I'm new to Nix), but I couldn't find any searching through nodejs.nix and related files.

The `nodejs` package allows me to pick whether I want `npm` to be installed as it is bundled with the `nodejs` distribution, but there doesn't appear to be an option to specify a different version of `npm`. Personally, this is useful as a stack I work with runs on node.js v14, but requires features that aren't available in the bundled version of npm (workspaces).

Due to the way nix works, I can't do `npm i -g npm` to upgrade as I would on other systems, so this needs to be done via nix.

I'm proposing that npm be packaged separately to allow installation of a specific version of `node.js` and a specific version of `npm` (so long as they're compatible).

**Metadata**
* homepage URL: https://www.npmjs.com/
* source URL: https://github.com/npm/cli
* license: The Artistic License 2.0
* platforms: unix, linux, darwin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129632
