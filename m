From: "DCsunset" <DCsunset@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: vite-node
Date: Thu, 27 Jul 2023 22:51:10 +0000
Message-ID: <245799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245799
X-GitHub-Login: DCsunset
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Vite-node is a Node.js runtime with Vite's resolvers and transformers. It supports running TypeScript files directly.

I'm willing to submit a PR for this package but need a few pointers. It seems that `node2nix` is no longer a recommended way to add node packages. However, vite-node doesn't provide `package-lock.json`. If using `buildNpmPackage`, I'll need to add a `package-lock.json` to the repository manually. I'm wondering which way could be better for this package.

**Metadata**

* homepage URL: https://www.npmjs.com/package/vite-node
* source URL: https://github.com/vitest-dev/vitest/tree/main/packages/vite-node
* license: MIT
* platforms: unix, linux, darwin, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245799
