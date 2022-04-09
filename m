From: "vkraven" <vkraven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.pycurl: disable failing tests, add SuperSandro2000 as maintainer
Date: Sat, 09 Apr 2022 00:20:36 +0000
Message-ID: <166335.c1093514311@nixpkgs.nixlore.dev>
In-Reply-To: <166335@nixpkgs.nixlore.dev>
References: <166335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166335#issuecomment-1093514311
X-GitHub-Login: vkraven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... Workaround is to disable services.printing, or to pull in this patch manually.

When you say "pull in this patch manually" for a dependency of `system-config-printer`, do you mean to 1) clone `nixpkgs`, 2) patch it there, and then 3) point `nix-channel` to this local copy as `<nixpkgs>`?

Sorry for the newbie question, still getting familiar with Nix here. `system.replaceRuntimeDependencies` didn't seem to do it for me.
