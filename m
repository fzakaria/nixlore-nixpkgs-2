From: "tnichols217" <tnichols217@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildMozillaMach: add options to disable signing requirement and to enable addon sideloading
Date: Sat, 25 Nov 2023 06:32:14 +0000
Message-ID: <244591.c1826230803@nixpkgs.nixlore.dev>
In-Reply-To: <244591@nixpkgs.nixlore.dev>
References: <244591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244591#issuecomment-1826230803
X-GitHub-Login: tnichols217
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh, just found out that the new package updates havent been merged into nixos-unstable yet, but the new package checking in wrapfirefox has, so the default builds of librewolf and firefox-devedition-unwrapped both dont actually build with the new flags yet.
