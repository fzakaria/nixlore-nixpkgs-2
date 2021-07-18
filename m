From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] llvmPackages_12: 12.0.0 -> 12.0.1
Date: Sun, 18 Jul 2021 10:29:38 +0000
Message-ID: <130529.c882034718@nixpkgs.nixlore.dev>
In-Reply-To: <130529@nixpkgs.nixlore.dev>
References: <130529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130529#issuecomment-882034718
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lots of rebuilds, I was only expecting a few... :o
Seems like rustc 1.52 started depending on LLVM 12: 76e136bb5eeb79de8a00a43f8c8dc6eef11934df

I could rebase this onto staging but with the bot it might make more sense to update the labels in #124484 and close this PR. Not sure which approach we prefer.
(cc @vcunat)
