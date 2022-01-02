From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpulseaudio: fix aarch64-darwin build
Date: Sun, 02 Jan 2022 08:17:54 +0000
Message-ID: <152371.c1003679548@nixpkgs.nixlore.dev>
In-Reply-To: <152371@nixpkgs.nixlore.dev>
References: <152371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152371#issuecomment-1003679548
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait... I think this should target staging...?

Edit: Reverted in #153176, @mikroskeem I am very sorry I didn't check that. Would you like to cherry-pick this and open a new PR that target `staging`? I think the reason for the mass rebuild to happen on linux is similar with https://github.com/NixOS/nixpkgs/pull/142091 (`NIX_CFLAGS_COMPILE = null` not equivalent to `NIX_CFLAGS_COMPILE = ""`).
