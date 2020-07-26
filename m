From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/networking: fix macvlan tests
Date: Sun, 26 Jul 2020 08:23:48 +0000
Message-ID: <93893.c663957921@nixpkgs.nixlore.dev>
In-Reply-To: <93893@nixpkgs.nixlore.dev>
References: <93893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93893#issuecomment-663957921
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good, though I can't say I really know DHCP or VLANs well. (And it fixes the test locally.)

I can't say I'm an expert either, but I noticed in the failing logs that it said there weren't any free addresses, which led me to try adding the range back in the config.
