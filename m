From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libredirect: fix on darwin
Date: Thu, 04 Nov 2021 22:23:36 +0000
Message-ID: <144653.c961478676@nixpkgs.nixlore.dev>
In-Reply-To: <144653@nixpkgs.nixlore.dev>
References: <144653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144653#issuecomment-961478676
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the macros are fine (or at least I've seen much uglier macros), and I haven't found any new failures on macos 10.15 & nixos x86_64.

I had to look up why the `DYLD_INSERT_LIBRARIES` thing was necessary at all, so it could probably do with a comment or something.
