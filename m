From: "aaronmondal" <aaronmondal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cudatoolkit: use nix-built dependencies to avoid spurious failures
Date: Mon, 10 Apr 2023 20:55:04 +0000
Message-ID: <224646.c1502309947@nixpkgs.nixlore.dev>
In-Reply-To: <224646@nixpkgs.nixlore.dev>
References: <224646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224646#issuecomment-1502309947
X-GitHub-Login: aaronmondal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge Ahh yeah of course we'd like to help 😊

We're trying to get a solid Nix/Bazel interop to work at this very moment, and also noticed that this is actually fairly hard to get working. Jax is also on the list of libraries we'll want to support well in `rules_ll` at some point, so this is absolutely within our scope. I'll take a look at the issues.

cc @jaroeichler @SpamDoodler @JannisFengler
