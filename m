From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphin-emu: remove stable, 5.0-17995 -> 5.0-18498
Date: Sun, 12 Feb 2023 19:14:29 +0000
Message-ID: <216019.c1427110381@nixpkgs.nixlore.dev>
In-Reply-To: <216019@nixpkgs.nixlore.dev>
References: <216019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216019#issuecomment-1427110381
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and plays my (you'll scarcely believe) legitimate backups on `aarch64-darwin`.

The Vulkan plugin doesn't load because the Qt wrap hook wraps the MoltenVK .dylib and breaks it. I'm not sure how best to fix it, it's probably ultimately a bug in the hook. We can undo the hook's action or just be okay with the fact that users will need to run on Metal.
